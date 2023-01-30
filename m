From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyhaversion: 22.8.0 -> 23.1.0
Date: Mon, 30 Jan 2023 10:27:17 +0000
Message-ID: <213543.patch.596d40d0986e@nixpkgs.nixlore.dev>
In-Reply-To: <213543@nixpkgs.nixlore.dev>
References: <213543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213543/commits/596d40d0986ead8d068a89a6a1b7215bf7d45ce1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ludeeus/pyhaversion/compare/refs/tags/22.8.0...23.1.0

Changelog: https://github.com/ludeeus/pyhaversion/releases/tag/23.1.0
---
 pkgs/development/python-modules/pyhaversion/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyhaversion/default.nix b/pkgs/development/python-modules/pyhaversion/default.nix
index 17966ad58b21..3bd3dad9679b 100644
--- a/pkgs/development/python-modules/pyhaversion/default.nix
+++ b/pkgs/development/python-modules/pyhaversion/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pyhaversion";
-  version = "22.8.0";
+  version = "23.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "ludeeus";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-30UHbxs0WZyIVyq0ai2PsoPTkvoYawS1OBhVbV0JVN8=";
+    hash = "sha256-HMJqZn0yzN2dP5WTRCbem1Xw8nyH2Hy7oVP4kEKHHAo=";
   };
 
   propagatedBuildInputs = [
@@ -40,7 +40,6 @@ buildPythonPackage rec {
       --replace "main" ${version}
   '';
 
-
   pythonImportsCheck = [
     "pyhaversion"
   ];
