From: "Grayson Head" <grayson@graysonhead.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bumping pythonPackages.cython: 0.29.28 -> 0.29.30
Date: Sun, 03 Jul 2022 06:31:53 +0000
Message-ID: <179979.patch.25cab39f48a8@nixpkgs.nixlore.dev>
In-Reply-To: <179979@nixpkgs.nixlore.dev>
References: <179979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179979/commits/25cab39f48a865b9702b845f684105751a756794
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Cython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
index 5ceabe766b86..f02a67a7a919 100644
--- a/pkgs/development/python-modules/Cython/default.nix
+++ b/pkgs/development/python-modules/Cython/default.nix
@@ -25,11 +25,11 @@ let
 
 in buildPythonPackage rec {
   pname = "Cython";
-  version = "0.29.28";
+  version = "0.29.30";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-1vrCNCgCww5RQmgo/ghP9N6xszhzZ8+Yl2uy5ktvjkU=";
+    sha256 = "sha256-IjW2Laj+b6i5lCLI5YPy+5XhQ4Z9M3tcdeS5oahl+eM=";
   };
 
   nativeBuildInputs = [
