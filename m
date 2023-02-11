From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/52] python310Packages.dissect: 3.3 -> 3.4
Date: Sat, 11 Feb 2023 10:31:46 +0000
Message-ID: <215796.patch.08ba92eedc8d@nixpkgs.nixlore.dev>
In-Reply-To: <215796@nixpkgs.nixlore.dev>
References: <215796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215796/commits/08ba92eedc8dd5c48f7c76eebe62d41b21a75294
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fox-it/dissect/releases/tag/3.4
---
 pkgs/development/python-modules/dissect/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect/default.nix b/pkgs/development/python-modules/dissect/default.nix
index 27e6b0122895..59db158b6636 100644
--- a/pkgs/development/python-modules/dissect/default.nix
+++ b/pkgs/development/python-modules/dissect/default.nix
@@ -10,12 +10,14 @@
 , dissect-extfs
 , dissect-fat
 , dissect-ffs
+, dissect-executable
 , dissect-hypervisor
 , dissect-ntfs
 , dissect-ole
 , dissect-regf
 , dissect-shellitem
 , dissect-sql
+, dissect-squashfs
 , dissect-target
 , dissect-util
 , dissect-vmfs
@@ -29,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "dissect";
-  version = "3.3";
+  version = "3.4";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -38,7 +40,7 @@ buildPythonPackage rec {
     owner = "fox-it";
     repo = "dissect";
     rev = "refs/tags/${version}";
-    hash = "sha256-1m5reKmPFSqMW/wYdiMw95l8A9E5FS8RHLb8/i1rQKY=";
+    hash = "sha256-+t6v553lP9NEimNlp48NQ+6dpIOrgfZ1FU3LNJF44YY=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -56,6 +58,7 @@ buildPythonPackage rec {
     dissect-etl
     dissect-eventlog
     dissect-evidence
+    dissect-executable
     dissect-extfs
     dissect-fat
     dissect-ffs
@@ -65,6 +68,7 @@ buildPythonPackage rec {
     dissect-regf
     dissect-shellitem
     dissect-sql
+    dissect-squashfs
     dissect-target
     dissect-util
     dissect-vmfs
