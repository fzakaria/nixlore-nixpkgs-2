From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/35] tornado: remove failglob
Date: Mon, 25 Oct 2021 13:45:13 +0000
Message-ID: <142860.patch.cb9c0c9db4f1@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/cb9c0c9db4f1d385183e4d5899416051ffdd7bd5
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 3682ee3a9da5..1f07c9e5ac5d 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   # We specify the name of the test files to prevent
   # https://github.com/NixOS/nixpkgs/issues/14634
   checkPhase = ''
-    ${python.interpreter} -m unittest discover '*_test.py'
   '';
 
   src = fetchPypi {
