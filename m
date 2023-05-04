From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.screenlogicpy: 0.8.2 -> 0.9.0
Date: Thu, 04 May 2023 21:44:09 +0000
Message-ID: <229988.patch.f9683d701926@nixpkgs.nixlore.dev>
In-Reply-To: <229988@nixpkgs.nixlore.dev>
References: <229988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229988/commits/f9683d7019262e2d898f34d76b0bfb0ce09a906a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dieselrabbit/screenlogicpy/compare/refs/tags/v0.8.2...v0.9.0

Changelog: https://github.com/dieselrabbit/screenlogicpy/releases/tag/v0.9.0
---
 pkgs/development/python-modules/screenlogicpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/screenlogicpy/default.nix b/pkgs/development/python-modules/screenlogicpy/default.nix
index 7ed829df1679..e37166f1c1af 100644
--- a/pkgs/development/python-modules/screenlogicpy/default.nix
+++ b/pkgs/development/python-modules/screenlogicpy/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "screenlogicpy";
-  version = "0.8.2";
+  version = "0.9.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "dieselrabbit";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-7w2cg+LfL3w2Xxf8s7lFxE/HkqZ6RBYp8LkZTOwgK+I=";
+    hash = "sha256-LtHa6JU0hWmGhNSqwJlWw5/3+Z/oRL4igYOLuod/BvQ=";
   };
 
   propagatedBuildInputs = [
