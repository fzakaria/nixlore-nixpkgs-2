From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.sphinx-design: 0.3.0 -> 0.4.1
Date: Thu, 13 Apr 2023 23:29:54 +0000
Message-ID: <226090.patch.85ca2954234f@nixpkgs.nixlore.dev>
In-Reply-To: <226090@nixpkgs.nixlore.dev>
References: <226090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226090/commits/85ca2954234f3cf8e07578a52896d9d74a1bfb3b
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://github.com/executablebooks/sphinx-design/releases/tag/v0.4.0
- https://github.com/executablebooks/sphinx-design/releases/tag/v0.4.1

Diff: https://github.com/executablebooks/sphinx-design/compare/v0.3.0...v0.4.1
---
 pkgs/development/python-modules/jupyter-book/default.nix  | 1 +
 pkgs/development/python-modules/sphinx-design/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
index fc3544ac70c5..81b89e77a8bb 100644
--- a/pkgs/development/python-modules/jupyter-book/default.nix
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -65,6 +65,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "docutils"
+    "sphinx-design"
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/sphinx-design/default.nix b/pkgs/development/python-modules/sphinx-design/default.nix
index dc0dc3076177..002b71b474b6 100644
--- a/pkgs/development/python-modules/sphinx-design/default.nix
+++ b/pkgs/development/python-modules/sphinx-design/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "sphinx-design";
-  version = "0.3.0";
+  version = "0.4.1";
 
   format = "flit";
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "sphinx_design";
-    hash = "sha256-cYP6H65Vs37wG9pRJaIe6EH1u8v1mjU4K+WYGAxM77o=";
+    hash = "sha256-W2QYukotw9g1kuoP9hpSqJH+chlaTDoYsvocdmjORwg=";
   };
 
   nativeBuildInputs = [ flit-core ];
