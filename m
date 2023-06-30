From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.deep-translator: 1.11.1 -> 1.11.4
Date: Fri, 30 Jun 2023 07:03:18 +0000
Message-ID: <240668.patch.bbdd411abf9d@nixpkgs.nixlore.dev>
In-Reply-To: <240668@nixpkgs.nixlore.dev>
References: <240668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240668/commits/bbdd411abf9d1449614cba319cc153b29663c87b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deep-translator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deep-translator/default.nix b/pkgs/development/python-modules/deep-translator/default.nix
index 758ea888b5f4..614affcc3fcb 100644
--- a/pkgs/development/python-modules/deep-translator/default.nix
+++ b/pkgs/development/python-modules/deep-translator/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "deep-translator";
-  version = "1.11.1";
+  version = "1.11.4";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "deep_translator";
     inherit version;
-    hash = "sha256-Q73sKqin8R8dUsMS9EjYXlxWDCSQb9R8wvvh4OXl6GY=";
+    hash = "sha256-gBJgxpIxE4cH6oiglV5ITbfUDiEMngrg93Ny/9pfS/U=";
   };
 
   nativeBuildInputs = [
