From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3.pkgs.gobject-stubs: Remove optional "dev" dependencies
Date: Thu, 17 Aug 2023 02:34:44 +0000
Message-ID: <249663.patch.518696b7c141@nixpkgs.nixlore.dev>
In-Reply-To: <249663@nixpkgs.nixlore.dev>
References: <249663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249663/commits/518696b7c1412c526c8b9bcadab3eb86002a2e32
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../python-modules/pygobject-stubs/default.nix         | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
index a1836cdbf2d6..2cecb2e3867c 100644
--- a/pkgs/development/python-modules/pygobject-stubs/default.nix
+++ b/pkgs/development/python-modules/pygobject-stubs/default.nix
@@ -26,16 +26,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  passthru.optional-dependencies = {
-    dev = [
-      black
-      codespell
-      isort
-      mypy
-      pre-commit
-      pygobject3
-    ];
-  };
 
   meta = with lib; {
     description = "PEP 561 Typing Stubs for PyGObject";
