From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.requirements-parser: propagate setuptools
Date: Sun, 25 Sep 2022 18:41:25 +0000
Message-ID: <192923.patch.266ce4914f64@nixpkgs.nixlore.dev>
In-Reply-To: <192923@nixpkgs.nixlore.dev>
References: <192923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192923/commits/266ce4914f64ec96fce44a75c1a65ad419b329ce
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requirements-parser/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/requirements-parser/default.nix b/pkgs/development/python-modules/requirements-parser/default.nix
index 3d51f4741af6..3e26c91014a4 100644
--- a/pkgs/development/python-modules/requirements-parser/default.nix
+++ b/pkgs/development/python-modules/requirements-parser/default.nix
@@ -4,6 +4,7 @@
 , poetry-core
 , pytestCheckHook
 , pythonOlder
+, setuptools
 , types-setuptools
 }:
 
@@ -26,6 +27,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    setuptools
     types-setuptools
   ];
 
