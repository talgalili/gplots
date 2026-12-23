suppressMessages(library(gplots))

set.seed(1)
x <- matrix(rnorm(50 * 4), nrow = 50, ncol = 4)

## Excluding rows (Rowv = FALSE / NULL / NA) should not compute a row dendrogram
res_col <- heatmap.2(x, Rowv = FALSE, dendrogram = "column")
stopifnot(is.null(res_col$rowDendrogram))
stopifnot(!is.null(res_col$colDendrogram))
stopifnot(identical(res_col$rowInd, nrow(x):1))

res_none <- heatmap.2(x, Rowv = FALSE, Colv = FALSE, dendrogram = "none")
stopifnot(is.null(res_none$rowDendrogram))
stopifnot(is.null(res_none$colDendrogram))
stopifnot(identical(res_none$rowInd, nrow(x):1))
stopifnot(identical(res_none$colInd, 1:ncol(x)))

res_null <- heatmap.2(x, Rowv = NULL, Colv = NULL, dendrogram = "none")
stopifnot(is.null(res_null$rowDendrogram))
stopifnot(is.null(res_null$colDendrogram))

res_na <- heatmap.2(x, Rowv = NA, Colv = NA, dendrogram = "none")
stopifnot(is.null(res_na$rowDendrogram))
stopifnot(is.null(res_na$colDendrogram))

## Excluding columns (Colv = FALSE) should not compute a column dendrogram
res_row <- heatmap.2(t(x), Colv = FALSE, dendrogram = "row")
stopifnot(!is.null(res_row$rowDendrogram))
stopifnot(is.null(res_row$colDendrogram))
stopifnot(identical(res_row$colInd, 1:nrow(x)))

## Symmetric matrix with Rowv = FALSE and Colv = "Rowv"
x_sym <- crossprod(x)
res_sym <- suppressWarnings(heatmap.2(x_sym, symm = TRUE, Rowv = FALSE))
stopifnot(is.null(res_sym$rowDendrogram))
stopifnot(is.null(res_sym$colDendrogram))
stopifnot(identical(res_sym$rowInd, nrow(x_sym):1))
stopifnot(identical(res_sym$colInd, 1:ncol(x_sym)))

## Local existence check should ignore unrelated ddr/ddc variables in caller env
ddr <- "outer"
ddc <- "outer"
res_env <- heatmap.2(x_sym, Rowv = FALSE, Colv = FALSE, dendrogram = "none")
stopifnot(is.null(res_env$rowDendrogram))
stopifnot(is.null(res_env$colDendrogram))
