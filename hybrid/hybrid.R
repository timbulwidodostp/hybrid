# Olah Data Semarang
# WhatsApp : +6285227746673
# IG : @olahdatasemarang_
# Hybrid model with structural shift (permits covariate-specific treatment effects) Use hybrid (endogenous) With (In) R Software
install.packages("remotes")
remotes::install_github("cran/endogenous")
library("endogenous")
library("hybrid")
require(mvtnorm)
# Estimate Hybrid model with structural shift (permits covariate-specific treatment effects) Use hybrid (endogenous) With (In) R Software
hybrid = read.csv("https://raw.githubusercontent.com/timbulwidodostp/hybrid/main/hybrid/hybrid.csv",sep = ";")
Y <- hybrid$Y
X1 <- hybrid$X1
X2 <- hybrid$X2
X3 <- hybrid$X3
Z <- hybrid$Z
hybrid_1 <- hybrid(Y ~ X1 + X2, probit = Z ~ X1 + X3)
hybrid_2 <- hybrid(Y ~ X1 + X2, probit = Z ~ X1 + X3, modifiers = Z ~ X1)
hybrid_3 <- hybrid(Y ~ X1 + X2, probit = Z ~ X1 + X3, modifiers = Z ~ X1, se = "M")
hybrid_1
hybrid_2
hybrid_3
# Hybrid model with structural shift (permits covariate-specific treatment effects) Use hybrid (endogenous) With (In) R Software
# Olah Data Semarang
# WhatsApp : +6285227746673
# IG : @olahdatasemarang_
# Finished
