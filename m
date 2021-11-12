From: "dunklecat" <github@dunklecat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] update formatting
Date: Fri, 12 Nov 2021 17:25:02 +0000
Message-ID: <145657.patch.8f5073b59e73@nixpkgs.nixlore.dev>
In-Reply-To: <145657@nixpkgs.nixlore.dev>
References: <145657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145657/commits/8f5073b59e731e8fbb2fa363f674669b714e222f
X-GitHub-Login: dunklecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nix-community.github.io/nixpkgs-fmt/
---
 pkgs/development/tools/godot/default.nix | 29 ++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index a9b8cc3ef439..e72ea1138428 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -1,6 +1,26 @@
-{ stdenv, lib, fetchFromGitHub, scons, pkg-config, udev, libX11, libXcursor
-, libXinerama, libXrandr, libXrender, libpulseaudio, libXi, libXext, libXfixes
-, freetype, openssl, alsa-lib, libGLU, zlib, yasm, withUdev ? true }:
+{ stdenv
+, lib
+, fetchFromGitHub
+, scons
+, pkg-config
+, udev
+, libX11
+, libXcursor
+, libXinerama
+, libXrandr
+, libXrender
+, libpulseaudio
+, libXi
+, libXext
+, libXfixes
+, freetype
+, openssl
+, alsa-lib
+, libGLU
+, zlib
+, yasm
+, withUdev ? true
+}:
 
 let
   options = {
@@ -8,7 +28,8 @@ let
     pulseaudio = false;
     udev = withUdev;
   };
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "godot";
   version = "3.4";
 
