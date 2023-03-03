From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pysnmplib: 5.0.21 -> 5.0
Date: Fri, 03 Mar 2023 20:54:17 +0000
Message-ID: <219404.patch.a231e6351e93@nixpkgs.nixlore.dev>
In-Reply-To: <219404@nixpkgs.nixlore.dev>
References: <219404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219404/commits/a231e6351e9353b99c24e4255b1b39db725a3f38
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pysnmp/pysnmp/compare/refs/tags/v5.0.21...v5.0

Changelog: https://github.com/pysnmp/pysnmp/releases/tag/v5.0
---
 pkgs/development/python-modules/pysnmplib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnmplib/default.nix b/pkgs/development/python-modules/pysnmplib/default.nix
index 3b1c8fe2b299..d998c9ead8f2 100644
--- a/pkgs/development/python-modules/pysnmplib/default.nix
+++ b/pkgs/development/python-modules/pysnmplib/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pysnmplib";
-  version = "5.0.21";
+  version = "5.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "pysnmp";
     repo = "pysnmp";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ejRIlRxDbdZgy7wHilSzunRTGn1uO6YLLmLxNrrHKss=";
+    hash = "sha256-+is/pa4ONfG6QX/lWdIPMrSJ7r/w2gIkUihXcSrmWZM=";
   };
 
   nativeBuildInputs = [
