From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python310Packages.matplotlib: add setuptools to nativeBuildInputs
Date: Sun, 02 Jul 2023 09:32:43 +0000
Message-ID: <241074.patch.169f3a1bbd14@nixpkgs.nixlore.dev>
In-Reply-To: <241074@nixpkgs.nixlore.dev>
References: <241074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241074/commits/169f3a1bbd14562fab8192e6608f99f9eaccfdea
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is propagated by setuptools-scm but that is maybe changing in the
future
---
 pkgs/development/python-modules/matplotlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index b35d6ec4a0a2..f063db1518ec 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -9,6 +9,7 @@
 # build-system
 , pkg-config
 , pybind11
+, setuptools
 , setuptools-scm
 
 # native libraries
@@ -115,6 +116,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     pkg-config
     pybind11
+    setuptools
     setuptools-scm
     numpy
   ];
