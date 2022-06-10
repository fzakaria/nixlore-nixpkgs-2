From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xdgmenumaker: format nix expression
Date: Fri, 10 Jun 2022 11:39:35 +0000
Message-ID: <177169.patch.953f40a8b988@nixpkgs.nixlore.dev>
In-Reply-To: <177169@nixpkgs.nixlore.dev>
References: <177169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177169/commits/953f40a8b988c2cafa1697911bc8a58aef9a9118
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7eff2eb4226e4a633c88428aeff602de6eebdb6e)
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
