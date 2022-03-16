From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix requirements format
Date: Wed, 16 Mar 2022 20:20:04 +0000
Message-ID: <164489.patch.9df2d7a140bb@nixpkgs.nixlore.dev>
In-Reply-To: <164489@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489/commits/9df2d7a140bb633f4a904a4e488deeeb85c5a25a
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/glslviewer/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
index 81c581877976..f97d6e823d90 100644
--- a/pkgs/development/tools/glslviewer/default.nix
+++ b/pkgs/development/tools/glslviewer/default.nix
@@ -1,8 +1,7 @@
-{
-    withFFMPG ? true,
-    stdenv, cmake, ninja, lib, fetchFromGitHub,
-    libX11, libXrandr, libXinerama, libXcursor, libXi, libXext, libGLU, ffmpeg,
-    Cocoa
+{ withFFMPG ? true
+, stdenv, cmake, ninja, lib, fetchFromGitHub
+, libX11, libXrandr, libXinerama, libXcursor, libXi, libXext, libGLU, ffmpeg
+, Cocoa
 }:
 
 stdenv.mkDerivation rec {
