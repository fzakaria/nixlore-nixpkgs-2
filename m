From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xdgmenumaker: format nix expression
Date: Mon, 06 Jun 2022 15:59:26 +0000
Message-ID: <176568.patch.7eff2eb4226e@nixpkgs.nixlore.dev>
In-Reply-To: <176568@nixpkgs.nixlore.dev>
References: <176568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176568/commits/7eff2eb4226e4a633c88428aeff602de6eebdb6e
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xdgmenumaker/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/xdgmenumaker/default.nix b/pkgs/applications/misc/xdgmenumaker/default.nix
index 00ae2df100e3..12b8b2c67019 100644
--- a/pkgs/applications/misc/xdgmenumaker/default.nix
+++ b/pkgs/applications/misc/xdgmenumaker/default.nix
@@ -1,4 +1,11 @@
-{ lib, fetchFromGitHub, txt2tags, python3Packages, glib, gobject-introspection, wrapGAppsHook }:
+{ lib
+, fetchFromGitHub
+, glib
+, gobject-introspection
+, python3Packages
+, txt2tags
+, wrapGAppsHook
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "xdgmenumaker";
@@ -26,8 +33,8 @@ python3Packages.buildPythonApplication rec {
   ];
 
   pythonPath = with python3Packages; [
-    pyxdg
     pygobject3
+    pyxdg
   ];
 
   makeFlags = [
