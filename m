From: "James Carragher" <james@carragher.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] format using nixpkgs-fmt
Date: Tue, 27 Sep 2022 14:51:16 +0000
Message-ID: <193191.patch.b157996ea273@nixpkgs.nixlore.dev>
In-Reply-To: <193191@nixpkgs.nixlore.dev>
References: <193191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193191/commits/b157996ea2736db14f7ad9db4c033cd85395b31a
X-GitHub-Login: jcarrag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/react-native-debugger/default.nix   | 32 +++++++++++++++++--
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
index 1ed61974f582..380b40ca2f0f 100644
--- a/pkgs/development/tools/react-native-debugger/default.nix
+++ b/pkgs/development/tools/react-native-debugger/default.nix
@@ -1,5 +1,30 @@
-{ lib , stdenv , fetchurl , unzip , cairo , xorg , gdk-pixbuf , fontconfig , pango , gnome , atk , at-spi2-atk , at-spi2-core
-, gtk3 , glib , freetype , dbus , nss , nspr , alsa-lib , cups , expat , udev , makeDesktopItem , libdrm , libxkbcommon , mesa
+{ lib
+, stdenv
+, fetchurl
+, unzip
+, cairo
+, xorg
+, gdk-pixbuf
+, fontconfig
+, pango
+, gnome
+, atk
+, at-spi2-atk
+, at-spi2-core
+, gtk3
+, glib
+, freetype
+, dbus
+, nss
+, nspr
+, alsa-lib
+, cups
+, expat
+, udev
+, makeDesktopItem
+, libdrm
+, libxkbcommon
+, mesa
 , makeWrapper
 }:
 
@@ -40,7 +65,8 @@ let
     xorg.libXrender
     xorg.libXScrnSaver
   ];
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "react-native-debugger";
   version = "0.13.0";
   src = fetchurl {
