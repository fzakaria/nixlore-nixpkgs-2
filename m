From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.xsdata: 23.7 -> 23.8
Date: Mon, 14 Aug 2023 14:19:40 +0000
Message-ID: <249135.patch.777cd5d56642@nixpkgs.nixlore.dev>
In-Reply-To: <249135@nixpkgs.nixlore.dev>
References: <249135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249135/commits/777cd5d56642b9ab27883e61ab7baf77705c9328
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/tefra/xsdata/blob/v23.8/CHANGES.rst
---
 pkgs/development/python-modules/xsdata/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xsdata/default.nix b/pkgs/development/python-modules/xsdata/default.nix
index 01ce788e2399..d44bd2d8d7da 100644
--- a/pkgs/development/python-modules/xsdata/default.nix
+++ b/pkgs/development/python-modules/xsdata/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "xsdata";
-  version = "23.7";
+  version = "23.8";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jXnpB42P9PjEgw7NoSCGE6S14oOkHkzTBFYb9vypaqw=";
+    hash = "sha256-VfA9TIgjbwRyZq/+VQug3RlHat/OagHz4K76x8gHjlY=";
   };
 
   postPatch = ''
