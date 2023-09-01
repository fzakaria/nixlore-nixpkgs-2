From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.syrupy: 4.2.1 -> 4.3.0
Date: Fri, 01 Sep 2023 15:05:41 +0000
Message-ID: <252795.patch.c2ca6b3ea9b6@nixpkgs.nixlore.dev>
In-Reply-To: <252795@nixpkgs.nixlore.dev>
References: <252795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252795/commits/c2ca6b3ea9b6fa7a1d3e1f34c1b73a93b9824a67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tophat/syrupy/compare/refs/tags/v4.2.1...4.3.0

Changelog: https://github.com/tophat/syrupy/releases/tag/v4.3.0
---
 pkgs/development/python-modules/syrupy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index 05f8ce74a3eca..f5da2da0be784 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "syrupy";
-  version = "4.2.1";
+  version = "4.3.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8.1";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "tophat";
     repo = "syrupy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-MXUuLw4+J/9JtXY1DYwBjj2sgAbO2cXQi1HnVRx3BhM=";
+    hash = "sha256-LYODe+92ubaj1tDAq1bH/fKE+XnrTiLx98OYgP4M24Q=";
   };
 
   nativeBuildInputs = [
