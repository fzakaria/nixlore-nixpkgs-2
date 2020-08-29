From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scs: 2.1.1 -> 2.1.2
Date: Sat, 29 Aug 2020 14:32:22 +0000
Message-ID: <96613.patch.0d66913f21cd@nixpkgs.nixlore.dev>
In-Reply-To: <96613@nixpkgs.nixlore.dev>
References: <96613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96613/commits/0d66913f21cdf19bb9a692f51337a85f5a383a02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/scs/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/scs/default.nix b/pkgs/development/libraries/science/math/scs/default.nix
index 3820f2b95275..3b3b9bf86f37 100644
--- a/pkgs/development/libraries/science/math/scs/default.nix
+++ b/pkgs/development/libraries/science/math/scs/default.nix
@@ -4,13 +4,13 @@ assert (!blas.isILP64) && (!lapack.isILP64);
 
 stdenv.mkDerivation rec {
   pname = "scs";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "cvxgrp";
     repo = "scs";
     rev = version;
-    sha256 = "14g5m3lcvrbwpq1bq0liq00jh0gm1947lg3z4jfsp43f6p5alb20";
+    sha256 = "1mh0jlkxix3c2jfiz977p54xkmq60sbmgkcadlckqnb9v97rxkzc";
   };
 
   # Actually link and add libgfortran to the rpath
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
       Numerical optimization package for solving large-scale convex cone problems
     '';
     homepage = "https://github.com/cvxgrp/scs";
+    changelog = "https://github.com/cvxgrp/scs/releases/tag/v${version}";
     license = licenses.mit;
     platforms = platforms.all;
     maintainers = [ maintainers.bhipple ];
