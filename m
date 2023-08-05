From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepin.{image-editor,deepin-album}: use opencv-mobile instead of opencv
Date: Sat, 05 Aug 2023 11:41:42 +0000
Message-ID: <247327.patch.5429697c7872@nixpkgs.nixlore.dev>
In-Reply-To: <247327@nixpkgs.nixlore.dev>
References: <247327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247327/commits/5429697c7872544ccea0d6230f81ed9625aea38b
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/apps/deepin-album/default.nix    | 4 ++--
 pkgs/desktops/deepin/library/image-editor/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-album/default.nix b/pkgs/desktops/deepin/apps/deepin-album/default.nix
index 49e2919c2fc0..47b2ab585b8d 100644
--- a/pkgs/desktops/deepin/apps/deepin-album/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-album/default.nix
@@ -15,7 +15,7 @@
 , image-editor
 , glibmm
 , freeimage
-, opencv
+, opencv-mobile
 , ffmpeg
 , ffmpegthumbnailer
 }:
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     image-editor
     glibmm
     freeimage
-    opencv
+    opencv-mobile
     ffmpeg
     ffmpegthumbnailer
   ];
diff --git a/pkgs/desktops/deepin/library/image-editor/default.nix b/pkgs/desktops/deepin/library/image-editor/default.nix
index 6133d38aff22..29f1162deeac 100644
--- a/pkgs/desktops/deepin/library/image-editor/default.nix
+++ b/pkgs/desktops/deepin/library/image-editor/default.nix
@@ -7,7 +7,7 @@
 , qttools
 , pkg-config
 , wrapQtAppsHook
-, opencv
+, opencv-mobile
 , freeimage
 , libmediainfo
 , ffmpegthumbnailer
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     dtkwidget
-    opencv
+    opencv-mobile
     freeimage
     libmediainfo
     ffmpegthumbnailer
