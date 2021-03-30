From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] julia_16: Apply @SuperSandro2000's suggestions from code review
Date: Tue, 30 Mar 2021 02:04:00 +0000
Message-ID: <118000.patch.005fbecbe6c7@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000/commits/005fbecbe6c706fa78d49daf0ee246254bf6ca9c
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/julia/1.6.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
index a3663cec1d78..ccb571fe9dd8 100644
--- a/pkgs/development/compilers/julia/1.6.nix
+++ b/pkgs/development/compilers/julia/1.6.nix
@@ -19,7 +19,6 @@ let
   majorVersion = "1";
   minorVersion = "6";
   maintenanceVersion = "0";
-  src_sha256 = "14qhd0vp2y9c6126niz37vkz3n7skd6h565fai3khhd0li63vka6";
   version = "${majorVersion}.${minorVersion}.${maintenanceVersion}";
 in
 
@@ -29,7 +28,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
-    sha256 = src_sha256;
+    sha256 = "14qhd0vp2y9c6126niz37vkz3n7skd6h565fai3khhd0li63vka6";
   };
 
   patches = [
