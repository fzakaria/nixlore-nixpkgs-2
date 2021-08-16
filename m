From: "Benjamin Asbach" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bottles: Add `pciutils` as `bottles` uses it to determine the graphics environment
Date: Mon, 16 Aug 2021 06:28:08 +0000
Message-ID: <134289.patch.b14a4ca00260@nixpkgs.nixlore.dev>
In-Reply-To: <134289@nixpkgs.nixlore.dev>
References: <134289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134289/commits/b14a4ca002601fd7433d15a5e1bfd859cf8f2df8
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bottles/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index 7fd6d6d584a2..dfac5d149a97 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -3,7 +3,7 @@
 , desktop-file-utils, gsettings-desktop-schemas, libnotify, libhandy
 , python3Packages, gettext
 , appstream-glib, gdk-pixbuf, glib, gobject-introspection, gspell, gtk3
-, steam-run-native, xdg-utils
+, steam-run-native, xdg-utils, pciutils
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -56,6 +56,7 @@ python3Packages.buildPythonApplication rec {
   ] ++ [
     steam-run-native
     xdg-utils
+    pciutils
   ];
 
   format = "other";
