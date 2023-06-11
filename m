From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jsonschema-spec: 0.1.4 -> 0.1.6
Date: Sun, 11 Jun 2023 11:40:15 +0000
Message-ID: <237181.patch.ca886e2b036d@nixpkgs.nixlore.dev>
In-Reply-To: <237181@nixpkgs.nixlore.dev>
References: <237181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237181/commits/ca886e2b036d8feffcaf9596c2cfb9b67749bbb3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/p1c2u/jsonschema-spec/releases/tag/0.1.5
https://github.com/p1c2u/jsonschema-spec/releases/tag/0.1.6
---
 pkgs/development/python-modules/jsonschema-spec/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-spec/default.nix b/pkgs/development/python-modules/jsonschema-spec/default.nix
index 2d7d82fd6e46..5352eaf4158f 100644
--- a/pkgs/development/python-modules/jsonschema-spec/default.nix
+++ b/pkgs/development/python-modules/jsonschema-spec/default.nix
@@ -6,13 +6,14 @@
 , jsonschema
 , pathable
 , pyyaml
+, requests
 , typing-extensions
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "jsonschema-spec";
-  version = "0.1.4";
+  version = "0.1.6";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
@@ -20,7 +21,7 @@ buildPythonPackage rec {
     owner = "p1c2u";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-kLCV9WPWGrVgpbueafMVqtGmj3ifrBzTChE2kyxpyZk=";
+    hash = "sha256-rXE7CNIKNbKcPoyiDM5qqN/E+q8L/tsMZWEetpUZJJw=";
   };
 
   postPatch = ''
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     jsonschema
     pathable
     pyyaml
+    requests
     typing-extensions
   ];
 
