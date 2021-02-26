From: "Vijay Lulla" <vijaylulla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: 4.0.3 -> 4.0.4
Date: Fri, 26 Feb 2021 22:45:34 +0000
Message-ID: <114515.patch.2c9d7ee3694e@nixpkgs.nixlore.dev>
In-Reply-To: <114515@nixpkgs.nixlore.dev>
References: <114515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114515/commits/2c9d7ee3694e0fcc5db9199ce3ff24eeb8cacf4a
X-GitHub-Login: vlulla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index e41dbb546ea4..34ad499ecb93 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -12,11 +12,11 @@
 assert (!blas.isILP64) && (!lapack.isILP64);
 
 stdenv.mkDerivation rec {
-  name = "R-4.0.3";
+  name = "R-4.0.4";
 
   src = fetchurl {
     url = "https://cran.r-project.org/src/base/R-4/${name}.tar.gz";
-    sha256 = "03cypg2qf7v9mq9mr9alz9w5y9m5kdgwbc97bp26pyymg253m609";
+    sha256 = "0bl098xcv8v316kqnf43v6gb4kcsv31ydqfm1f7qr824jzb2fgsj";
   };
 
   dontUseImakeConfigure = true;
