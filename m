From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] icecat: remove gconf dependency
Date: Fri, 11 Feb 2022 14:27:07 +0000
Message-ID: <159252.patch.a30aeccad6b9@nixpkgs.nixlore.dev>
In-Reply-To: <159252@nixpkgs.nixlore.dev>
References: <159252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159252/commits/a30aeccad6b98a2e990f07fd66cd0ad42d35c0b0
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/icecat-bin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/icecat-bin/default.nix b/pkgs/applications/networking/browsers/icecat-bin/default.nix
index 2427570a59d0..c4c7b47aefac 100644
--- a/pkgs/applications/networking/browsers/icecat-bin/default.nix
+++ b/pkgs/applications/networking/browsers/icecat-bin/default.nix
@@ -3,7 +3,6 @@
 , fetchzip
 , autoPatchelfHook
 , wrapGAppsHook
-, gnome2
 , gtk2
 , nss
 , xdg-utils
@@ -14,6 +13,7 @@
 , cups
 , curl
 , dbus
+, dbus-glib
 , expat
 , fontconfig
 , freetype
@@ -72,12 +72,12 @@ stdenv.mkDerivation rec {
     cups
     curl
     dbus
+    dbus-glib
     expat
     fontconfig.lib
     freetype
     gdk-pixbuf
     glib
-    gnome2.GConf
     gtk2
     gtk3
     libX11
