From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.zigpy: 0.55.0 -> 0.56.0
Date: Wed, 07 Jun 2023 11:59:09 +0000
Message-ID: <236444.patch.a30fc1628213@nixpkgs.nixlore.dev>
In-Reply-To: <236444@nixpkgs.nixlore.dev>
References: <236444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236444/commits/a30fc162821394bc5eeca6d5f5fcdef26ec34db1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy/compare/refs/tags/0.55.0...0.56.0

Changelog: https://github.com/zigpy/zigpy/releases/tag/0.56.0
---
 pkgs/development/python-modules/zigpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index d7263a802d28..05a081560775 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "zigpy";
-  version = "0.55.0";
+  version = "0.56.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zigpy";
     rev = "refs/tags/${version}";
-    hash = "sha256-fc98V6KJ7zROgNktHZlWj9/BQRbCIWYT5Px09mFrwHQ=";
+    hash = "sha256-7oEPIIjkN8cTqA+birOrrYK6lIxSOtimFrDb8sR7qYY=";
   };
 
   propagatedBuildInputs = [
