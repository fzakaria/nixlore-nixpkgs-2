From: "Ofek Lev" <ofekmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python310Packages.hatchling: 0.25.0 -> 1.0.0
Date: Wed, 18 May 2022 02:50:58 +0000
Message-ID: <173450.patch.628b12b60347@nixpkgs.nixlore.dev>
In-Reply-To: <173450@nixpkgs.nixlore.dev>
References: <173450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173450/commits/628b12b603477e23ea89371f669376b28ca7ce81
X-GitHub-Login: ofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatchling/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 6385b32a48cf..f03962f8c534 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -15,13 +15,13 @@
 , build
 , python
 , requests
-, toml
+, tomli
 , virtualenv
 }:
 
 let
   pname = "hatchling";
-  version = "0.25.0";
+  version = "1.0.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -29,7 +29,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-k/bjZvGaOjZshVr6w3Jb7XaC1dAOlIaraFQKCth2ZII=";
+    hash = "d235a5fa8aff89e8d9d6d4033594aa4c3bc00ec5e31d3e80c153bfcf951b4f98";
   };
 
   # listed in backend/src/hatchling/ouroboros.py
@@ -56,7 +56,7 @@ buildPythonPackage {
     build
     packaging
     requests
-    toml
+    tomli
     virtualenv
   ];
 
@@ -72,7 +72,7 @@ buildPythonPackage {
 
   meta = with lib; {
     description = "Modern, extensible Python build backend";
-    homepage = "https://ofek.dev/hatch/latest/";
+    homepage = "https://hatch.pypa.io/latest/";
     license = licenses.mit;
     maintainers = with maintainers; [ hexa ofek ];
   };
