From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqt-builder: 1.14.1 -> 1.15.1
Date: Mon, 12 Jun 2023 14:20:05 +0000
Message-ID: <237362.patch.d1ec554e7b3d@nixpkgs.nixlore.dev>
In-Reply-To: <237362@nixpkgs.nixlore.dev>
References: <237362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237362/commits/d1ec554e7b3d2b82cd63434d2fc1e92aa5bb7c6d
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt-builder/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt-builder/default.nix b/pkgs/development/python-modules/pyqt-builder/default.nix
index 0227aa102331..d1eef8f0d4a9 100644
--- a/pkgs/development/python-modules/pyqt-builder/default.nix
+++ b/pkgs/development/python-modules/pyqt-builder/default.nix
@@ -1,16 +1,16 @@
-{ lib, fetchPypi, buildPythonPackage, packaging, sip }:
+{ lib, fetchPypi, buildPythonPackage, packaging, sip, setuptools }:
 
 buildPythonPackage rec {
   pname = "pyqt-builder";
-  version = "1.14.1";
+  version = "1.15.1";
 
   src = fetchPypi {
     pname = "PyQt-builder";
     inherit version;
-    hash = "sha256-g7w+MAr/i0FAWAS2qcKRM4mrWcSK2fDLhYSm73O8pQI=";
+    hash = "sha256-or08+/lS6VkUHf5VtEtFGqlFyokW0bdzhQuy+cD6KYU=";
   };
 
-  propagatedBuildInputs = [ packaging sip ];
+  propagatedBuildInputs = [ packaging sip setuptools ];
 
   pythonImportsCheck = [ "pyqtbuild" ];
 
