From: "cafkafk" <christinaafk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bumped version
Date: Sat, 03 Sep 2022 13:51:40 +0000
Message-ID: <189605.patch.e9720254d0c6@nixpkgs.nixlore.dev>
In-Reply-To: <189605@nixpkgs.nixlore.dev>
References: <189605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189605/commits/e9720254d0c6901cc895b0919456150c4edf2db7
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/wpgtk/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
index 48b3bbffd324..212208907c7a 100644
--- a/pkgs/tools/X11/wpgtk/default.nix
+++ b/pkgs/tools/X11/wpgtk/default.nix
@@ -1,20 +1,20 @@
 { lib, python3Packages, fetchFromGitHub, libxslt,
-  gobject-introspection, gtk3, wrapGAppsHook, gnome }:
+  gobject-introspection, gtk, wrapGAppsHook, gnome }:
 
 python3Packages.buildPythonApplication rec {
   pname = "wpgtk";
-  version = "6.5.0";
+  version = "6.5.5";
 
   src = fetchFromGitHub {
     owner = "deviantfero";
     repo = "wpgtk";
     rev = version;
-    sha256 = "0gv607jrdfbmadjyy3pbrj5ksh1dmaw5hz7l8my2z7sh0ifds0n2";
+    sha256 = "sha256-g3flxQNiNta+uL4t21Lhpij8b5yB78SJLGaFpTcm9fE=";
   };
 
   buildInputs = [
     wrapGAppsHook
-    gtk3
+    gtk
     gobject-introspection
     gnome.adwaita-icon-theme
     libxslt
