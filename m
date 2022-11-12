From: "Alexandre Acebedo" <alexandre.acebedo@qorvo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaysettings: 0.3.0 -> 0.4.0
Date: Sat, 12 Nov 2022 13:12:05 +0000
Message-ID: <200854.patch.702820b5b4b3@nixpkgs.nixlore.dev>
In-Reply-To: <200854@nixpkgs.nixlore.dev>
References: <200854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200854/commits/702820b5b4b39324ea6c2dac61034b4c65bd4b08
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/swaysettings/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/swaysettings/default.nix b/pkgs/applications/misc/swaysettings/default.nix
index ae0e76bed54c..ce5672337be0 100644
--- a/pkgs/applications/misc/swaysettings/default.nix
+++ b/pkgs/applications/misc/swaysettings/default.nix
@@ -8,10 +8,12 @@
 , glib
 , gobject-introspection
 , gsettings-desktop-schemas
+, gtk-layer-shell
 , gtk3
 , json-glib
 , libgee
 , libhandy
+, libpulseaudio
 , libxml2
 , meson
 , ninja
@@ -25,13 +27,13 @@
 
 stdenv.mkDerivation rec {
   pname = "swaysettings";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwaySettings";
     rev = "v${version}";
-    hash = "sha256-2bbB+37t6chbdnOSpIolAsy7aD9i1UizWqkcF8Frfsk=";
+    hash = "sha256-dn3n5DOAsw0FeXBkh19A2qB/5O+RyA2/Fj5PVtMOyL0=";
   };
 
   nativeBuildInputs = [
@@ -52,10 +54,12 @@ stdenv.mkDerivation rec {
     glib
     gobject-introspection
     gsettings-desktop-schemas
+    gtk-layer-shell
     gtk3
     json-glib
     libgee
     libhandy
+    libpulseaudio
     libxml2
     pantheon.granite
   ];
