From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-pkcs11: 0.9.4 -> 0.10.1
Date: Sun, 13 Dec 2026 22:02:23 +0000
Message-ID: <602070.patch.c73695e6a731@nixpkgs.nixlore.dev>
In-Reply-To: <602070@nixpkgs.nixlore.dev>
References: <602070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602070/commits/c73695e6a731b617fd05589f0f112c53297fa430
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyauth/python-pkcs11/compare/v0.9.4...v0.10.1

Changelog: https://github.com/pyauth/python-pkcs11/releases/tag/v0.10.1
---
 pkgs/development/python-modules/python-pkcs11/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-pkcs11/default.nix b/pkgs/development/python-modules/python-pkcs11/default.nix
index 53ee5b1cf1a7..c40fe067bb68 100644
--- a/pkgs/development/python-modules/python-pkcs11/default.nix
+++ b/pkgs/development/python-modules/python-pkcs11/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "python-pkcs11";
-  version = "0.9.4";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "python-pkcs11";
     tag = "v${version}";
-    hash = "sha256-9RVUtUe+Af5nTDaMeipdijLK4Un/SGRAQIztVKQZZzQ=";
+    hash = "sha256-fv3tkBp7wWLzMIPsRWF/ErUOGzkyVv4wJuUNawl2LwU=";
   };
 
   build-system = [
