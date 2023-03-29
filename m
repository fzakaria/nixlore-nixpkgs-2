From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.sasmodels: 1.0.6 -> 1.0.7
Date: Wed, 29 Mar 2023 23:50:17 +0000
Message-ID: <223818.patch.228052d28e80@nixpkgs.nixlore.dev>
In-Reply-To: <223818@nixpkgs.nixlore.dev>
References: <223818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223818/commits/228052d28e80dc91d1e0e88ea1f77d4d773c35c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sasmodels/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
index 77d28ae4da1e..a0e1907c9b1d 100644
--- a/pkgs/development/python-modules/sasmodels/default.nix
+++ b/pkgs/development/python-modules/sasmodels/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "sasmodels";
-  version = "1.0.6";
+  version = "1.0.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,8 +21,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "SasView";
     repo = "sasmodels";
-    rev = "v${version}";
-    hash = "sha256-RVEPu07gp1ScciJQmjizyELcOD2WSjIlxunj5LnmXdw=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-GZQYVvQ4bEBizTmJ+o5fIfGr8gn2/4uD3PxIswEjzSE=";
   };
 
   buildInputs = [
