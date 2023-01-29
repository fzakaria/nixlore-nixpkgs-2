From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixinsight: remove qtwebkit
Date: Sun, 29 Jan 2023 23:44:30 +0000
Message-ID: <213475.patch.e03dc5413303@nixpkgs.nixlore.dev>
In-Reply-To: <213475@nixpkgs.nixlore.dev>
References: <213475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213475/commits/e03dc5413303b7ebf3a3e8e01e2395adc1a8b041
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/pixinsight/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/pixinsight/default.nix b/pkgs/applications/graphics/pixinsight/default.nix
index b6e03baace81..9cf2e50ea3b2 100644
--- a/pkgs/applications/graphics/pixinsight/default.nix
+++ b/pkgs/applications/graphics/pixinsight/default.nix
@@ -2,7 +2,7 @@
 , mailcap, libGL, libpulseaudio, alsa-lib, nss, gd, gst_all_1, nspr, expat, fontconfig
 , dbus, glib, zlib, openssl, libdrm, cups, avahi-compat, xorg, wayland, libudev0-shim
 # Qt 5 subpackages
-, qtbase, qtgamepad, qtserialport, qtserialbus, qtvirtualkeyboard, qtmultimedia, qtwebkit, qt3d, mlt
+, qtbase, qtgamepad, qtserialport, qtserialbus, qtvirtualkeyboard, qtmultimedia, qt3d, mlt
 }:
 
 stdenv.mkDerivation rec {
@@ -62,7 +62,6 @@ stdenv.mkDerivation rec {
     qtserialbus
     qtvirtualkeyboard
     qtmultimedia
-    qtwebkit
   ] ++ (with xorg; [
     libX11
     libXdamage
