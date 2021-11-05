From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] bespoke: master does not like utilinux (not a problem locally). Useless anyway.
Date: Fri, 05 Nov 2021 07:33:26 +0000
Message-ID: <144708.patch.ca2bb94c742b@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708/commits/ca2bb94c742bccfcab28395e24d3141205b215af
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bespokesynth/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index beea32af3e78..b001ad1d70e7 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -3,7 +3,7 @@
 , libjack2, alsa-lib, alsa-tools, freetype, libusb1
 , libX11, libXrandr, libXinerama, libXext, libXcursor, libGL
 , libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor
-, gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf, utillinux
+, gtk3, webkitgtk, python3, curl, pcre, mount, gnome, patchelf,
 , buildType ? "Release" # "Debug", or "Release"
 # It is not allowed to distribute binaries with the VST2 SDK plugin without a license
 # (the author of Bespoke has such a licence but not Nix). VST3 should work out of the box.
@@ -69,7 +69,6 @@ stdenv.mkDerivation rec {
     pcre
     mount
     patchelf
-    utillinux
   ];
 
   # Ensure zenity is available, or it won't be able to open new files.
