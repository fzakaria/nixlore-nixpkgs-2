From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.python-roborock: 0.12.0 -> 0.13.0
Date: Fri, 05 May 2023 23:17:17 +0000
Message-ID: <230226.patch.546f79b3eaf7@nixpkgs.nixlore.dev>
In-Reply-To: <230226@nixpkgs.nixlore.dev>
References: <230226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230226/commits/546f79b3eaf73868ba747830313800cf3c1b65de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v0.12.0...0.13.0

Changelog: https://github.com/humbertogontijo/python-roborock/blob/v0.13.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index f60ac8fe0ea5..ff7f52394fff 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "0.12.0";
+  version = "0.13.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "humbertogontijo";
     repo = "python-roborock";
     rev = "refs/tags/v${version}";
-    hash = "sha256-YS/5l+1p36IQ5vUKuUKT8ipqHVfpY5fAo+FmDpKwtnU=";
+    hash = "sha256-ZjhibEfMqbjVW+/K4oqs0i9X/fRHRusRSqghFdM9MjI=";
   };
 
   nativeBuildInputs = [
