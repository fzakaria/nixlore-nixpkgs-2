From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python310Packages.xarray: 2023.2.0 -> 2023.7.0
Date: Fri, 28 Jul 2023 19:42:40 +0000
Message-ID: <245935.patch.7fdc9291b6d7@nixpkgs.nixlore.dev>
In-Reply-To: <245935@nixpkgs.nixlore.dev>
References: <245935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245935/commits/7fdc9291b6d76347bbfdd79fbea89df74472b924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydata/xarray/releases/tag/v2023.03.0
https://github.com/pydata/xarray/releases/tag/v2023.04.0
https://github.com/pydata/xarray/releases/tag/v2023.04.1
https://github.com/pydata/xarray/releases/tag/v2023.04.2
https://github.com/pydata/xarray/releases/tag/v2023.05.0
https://github.com/pydata/xarray/releases/tag/v2023.06.0
https://github.com/pydata/xarray/releases/tag/v2023.07.0
---
 pkgs/development/python-modules/xarray/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index e700f630b665..bf8b03aa0969 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "xarray";
-  version = "2023.2.0";
+  version = "2023.7.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qnYFAKLY+L6O/Y87J6lLKvOwqMLANzR9WV6vb/Cdinc=";
+    hash = "sha256-2s4v2/G3/xhdnBImokv4PCrlLzJT2/6A4X0RYmANBVw=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
