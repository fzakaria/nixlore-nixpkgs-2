From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.dvc-data: 0.28.4 -> 0.35.1
Date: Sun, 22 Jan 2023 17:12:43 +0000
Message-ID: <212136.patch.85256447c127@nixpkgs.nixlore.dev>
In-Reply-To: <212136@nixpkgs.nixlore.dev>
References: <212136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212136/commits/85256447c127db2b3e1671a26158f8677dc080ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/dvc-data/compare/refs/tags/0.28.4...0.35.1

Changelog: https://github.com/iterative/dvc-data/releases/tag/0.35.1
---
 pkgs/development/python-modules/dvc-data/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-data/default.nix b/pkgs/development/python-modules/dvc-data/default.nix
index 29a8d835b63d..a5f557c2cc6f 100644
--- a/pkgs/development/python-modules/dvc-data/default.nix
+++ b/pkgs/development/python-modules/dvc-data/default.nix
@@ -8,13 +8,14 @@
 , nanotime
 , pygtrie
 , pythonOlder
-, shortuuid
 , setuptools-scm
+, shortuuid
+, sqltrie
 }:
 
 buildPythonPackage rec {
   pname = "dvc-data";
-  version = "0.28.4";
+  version = "0.35.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -23,7 +24,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-ocwOIhguH460+HJ0sE5Wj+KOiyG4NprJ+QaO+YtfTGU=";
+    hash = "sha256-MyYRkClbJDcMgwAHcESY0Bo7LgAFpDtkOVmVRUJ7jME=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -40,6 +41,7 @@ buildPythonPackage rec {
     nanotime
     pygtrie
     shortuuid
+    sqltrie
   ];
 
   # Tests depend on upath which is unmaintained and only available as wheel
