From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/39] python3.pkgs.gobject-stubs: Remove optional "dev" dependencies
Date: Mon, 28 Aug 2023 10:00:12 +0000
Message-ID: <251939.patch.bc5b54f12366@nixpkgs.nixlore.dev>
In-Reply-To: <251939@nixpkgs.nixlore.dev>
References: <251939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251939/commits/bc5b54f123660afd3ed18e791d6c5943dc4f81e8
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../python-modules/pygobject-stubs/default.nix         | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
index a1836cdbf2d6d..2cecb2e3867c1 100644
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
