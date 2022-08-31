From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] supertux: format
Date: Wed, 31 Aug 2022 11:49:36 +0000
Message-ID: <189103.patch.8cda622db134@nixpkgs.nixlore.dev>
In-Reply-To: <189103@nixpkgs.nixlore.dev>
References: <189103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189103/commits/8cda622db1349972fb69bf77469870558c1475e3
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/supertux/default.nix | 37 ++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/supertux/default.nix b/pkgs/games/supertux/default.nix
index 067ce78fae9c..7f18167476a4 100644
--- a/pkgs/games/supertux/default.nix
+++ b/pkgs/games/supertux/default.nix
@@ -1,6 +1,21 @@
-{ lib, stdenv, fetchurl, cmake, pkg-config, SDL2, SDL2_image , curl
-, libogg, libvorbis, libGLU, libGL, openal, boost, glew
-, libpng, freetype, glm
+{ lib
+, stdenv
+, fetchurl
+, cmake
+, pkg-config
+, SDL2
+, SDL2_image
+, curl
+, libogg
+, libvorbis
+, libGLU
+, libGL
+, openal
+, boost
+, glew
+, libpng
+, freetype
+, glm
 }:
 
 stdenv.mkDerivation rec {
@@ -14,8 +29,20 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config cmake ];
 
-  buildInputs = [ SDL2 SDL2_image curl libogg libvorbis libGLU libGL openal boost glew
-    libpng freetype glm
+  buildInputs = [
+    SDL2
+    SDL2_image
+    curl
+    libogg
+    libvorbis
+    libGLU
+    libGL
+    openal
+    boost
+    glew
+    libpng
+    freetype
+    glm
   ];
 
   cmakeFlags = [ "-DENABLE_BOOST_STATIC_LIBS=OFF" ];
