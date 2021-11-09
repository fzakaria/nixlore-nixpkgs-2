From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] cinelerra: minor formatting
Date: Tue, 09 Nov 2021 09:29:35 +0000
Message-ID: <145178.patch.8eeb5acb07c3@nixpkgs.nixlore.dev>
In-Reply-To: <145178@nixpkgs.nixlore.dev>
References: <145178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145178/commits/8eeb5acb07c35644403bffd7a25f511d87ca6bb1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/cinelerra/default.nix | 73 ++++++++++---------
 1 file changed, 37 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/video/cinelerra/default.nix b/pkgs/applications/video/cinelerra/default.nix
index 35138ec739f5..0ce0623ec9d9 100644
--- a/pkgs/applications/video/cinelerra/default.nix
+++ b/pkgs/applications/video/cinelerra/default.nix
@@ -63,45 +63,46 @@ stdenv.mkDerivation {
   preBuild = ''
     make -C cinelerra versioninfo.h
   '';
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ automake autoconf libtool pkg-config file intltool ];
-  buildInputs =
-    [
-      faad2
-      faac
-      a52dec
-      alsa-lib
-      fftw
-      lame
-      libavc1394
-      libiec61883
-      libraw1394
-      libsndfile
-      libvorbis
-      libogg
-      libjpeg
-      libtiff
-      freetype
-      mjpegtools
-      x264
-      gettext
-      openexr
-      libXext
-      libXxf86vm
-      libXv
-      libXi
-      libX11
-      libXft
-      xorgproto
-      libtheora
-      libpng
-      libdv
-      libuuid
-      nasm
-      perl
-      fontconfig
-    ];
+
+  buildInputs = [
+    faad2
+    faac
+    a52dec
+    alsa-lib
+    fftw
+    lame
+    libavc1394
+    libiec61883
+    libraw1394
+    libsndfile
+    libvorbis
+    libogg
+    libjpeg
+    libtiff
+    freetype
+    mjpegtools
+    x264
+    gettext
+    openexr
+    libXext
+    libXxf86vm
+    libXv
+    libXi
+    libX11
+    libXft
+    xorgproto
+    libtheora
+    libpng
+    libdv
+    libuuid
+    nasm
+    perl
+    fontconfig
+  ];
 
   meta = with lib; {
     description = "Professional video editing and compositing environment (community version)";
