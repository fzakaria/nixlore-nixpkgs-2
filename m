From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pikchr: unstable-2022-06-20 -> unstable-2022-12-07
Date: Thu, 19 Jan 2023 10:23:31 +0000
Message-ID: <211555.patch.4dcc68db4881@nixpkgs.nixlore.dev>
In-Reply-To: <211555@nixpkgs.nixlore.dev>
References: <211555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211555/commits/4dcc68db48813c751fa1ed0e3aea79d73eb52e4d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use fetchfossil
---
 pkgs/tools/graphics/pikchr/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/graphics/pikchr/default.nix b/pkgs/tools/graphics/pikchr/default.nix
index c8c1bd8d9515..aed3d485c4ad 100644
--- a/pkgs/tools/graphics/pikchr/default.nix
+++ b/pkgs/tools/graphics/pikchr/default.nix
@@ -1,16 +1,17 @@
 { lib
 , stdenv
-, fetchurl
+, fetchfossil
 }:
 
 stdenv.mkDerivation {
   pname = "pikchr";
   # To update, use the last check-in in https://pikchr.org/home/timeline?r=trunk
-  version = "unstable-2022-06-20";
+  version = "unstable-2022-12-07";
 
-  src = fetchurl {
-    url = "https://pikchr.org/home/tarball/d9ee756594b6eb64/pikchr.tar.gz";
-    sha256 = "sha256-ML+gymFrBay1kly7NYsxo0I1qNMoZPzNI3ClBTrWlHw=";
+  src = fetchfossil {
+    url = "https://pikchr.org/home";
+    rev = "21ca6b843d65c404";
+    sha256 = "sha256-fp06GqpLa/szRCS54KJ+SkT602oWvK3KyDFFjTmpNfI=";
   };
 
   # can't open generated html files
