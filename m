From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.python-roborock: 0.13.0 -> 0.13.2
Date: Fri, 05 May 2023 23:17:18 +0000
Message-ID: <230226.patch.184bf3ac0ff6@nixpkgs.nixlore.dev>
In-Reply-To: <230226@nixpkgs.nixlore.dev>
References: <230226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230226/commits/184bf3ac0ff60feabfe15904f72f4cd0c43d49d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v0.13.0...0.13.2

Changelog: https://github.com/humbertogontijo/python-roborock/blob/v0.13.2/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index ff7f52394fff..d5864d2b65b9 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "0.13.0";
+  version = "0.13.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "humbertogontijo";
     repo = "python-roborock";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ZjhibEfMqbjVW+/K4oqs0i9X/fRHRusRSqghFdM9MjI=";
+    hash = "sha256-RpKN8PkBgsYTzgAv2PxMeatulRevmPnNED1Uat4GL2o=";
   };
 
   nativeBuildInputs = [
