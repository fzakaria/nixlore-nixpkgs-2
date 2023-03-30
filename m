From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pydata-sphinx-theme: 0.13.1 -> 0.13.3
Date: Thu, 30 Mar 2023 01:33:07 +0000
Message-ID: <223833.patch.1fd4a024e11d@nixpkgs.nixlore.dev>
In-Reply-To: <223833@nixpkgs.nixlore.dev>
References: <223833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223833/commits/1fd4a024e11d0e100956e33a46ebee39ef470b95
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydata/pydata-sphinx-theme/releases/tag/v0.13.2
https://github.com/pydata/pydata-sphinx-theme/releases/tag/v0.13.3
---
 .../python-modules/pydata-sphinx-theme/default.nix          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydata-sphinx-theme/default.nix b/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
index 830d7bde55b6..a9fe89026b68 100644
--- a/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
+++ b/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
@@ -7,11 +7,12 @@
 , beautifulsoup4
 , docutils
 , packaging
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "pydata-sphinx-theme";
-  version = "0.13.1";
+  version = "0.13.3";
 
   format = "wheel";
 
@@ -22,7 +23,7 @@ buildPythonPackage rec {
     dist = "py3";
     python = "py3";
     pname = "pydata_sphinx_theme";
-    hash = "sha256-zinB3nlh1hbfol9MOpYZgY1LstSpmF7QeDZ68pT7zMI=";
+    hash = "sha256-v0HKbBxiFukp4og05AS/yQ4IC1GRW751Y7Xm/acDVPA=";
   };
 
   propagatedBuildInputs = [
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     beautifulsoup4
     docutils
     packaging
+    typing-extensions
   ];
 
   pythonImportsCheck = [
