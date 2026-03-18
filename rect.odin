package a


winScreenXYToMyXY :: proc(winXY: Position) -> (myXY: Position) {
	myXY.x = winXY.x
	myXY.y = 2160 - winXY.y
	return
}

centerPointToFourCornerPoint :: proc(
	centerPoint: Position,
	halfSideLength: f32 = 50,
) -> (
	cornerPoint: [4]Position,
) {
	cornerPoint[0] = Position {
		x = centerPoint.x - halfSideLength,
		y = centerPoint.y + halfSideLength,
	}
	cornerPoint[1] = Position {
		x = centerPoint.x + halfSideLength,
		y = centerPoint.y + halfSideLength,
	}
	cornerPoint[2] = Position {
		x = centerPoint.x - halfSideLength,
		y = centerPoint.y - halfSideLength,
	}
	cornerPoint[3] = Position {
		x = centerPoint.x + halfSideLength,
		y = centerPoint.y - halfSideLength,
	}
	return
}

fourPointToSixVertex :: proc(cornerPoint: [4]Position) -> (oneVertexData: [6]Position) {
	oneVertexData[0] = cornerPoint[0]
	oneVertexData[1] = cornerPoint[1]
	oneVertexData[2] = cornerPoint[2]
	oneVertexData[3] = cornerPoint[2]
	oneVertexData[4] = cornerPoint[1]
	oneVertexData[5] = cornerPoint[3]
	return
}


sixVertexTo36F32 :: proc(sixVertex: [6]Position) -> (rectVertex36: [36]f32) {

	for v, i in sixVertex {
		sixF32 := vertexToSixF32(v)
		for v, j in sixF32 {
			rectVertex36[i * 6 + j] = v
		}
	}
	vertexToSixF32 :: proc(vertex: Position) -> (sixF32: [6]f32) {
		color := color.c372
		r, g, b, a := color.r, color.g, color.b, color.a

		sixF32[0] = vertex.x / WIDTH * 2 - 1
		sixF32[1] = vertex.y / HEIGHT * 2 - 1
		sixF32[2] = r
		sixF32[3] = g
		sixF32[4] = b
		sixF32[5] = a
		return
	}
	return
}
