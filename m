From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3.pkgs.diofant: add build dependencies
Date: Tue, 01 Aug 2023 09:33:46 +0000
Message-ID: <246529.patch.2861138efcda@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/2861138efcda585de1bb3296e6e262408e4f51d9
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diofant/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
index 89cf7d910127..dc18be6841cf 100644
--- a/pkgs/development/python-modules/diofant/default.nix
+++ b/pkgs/development/python-modules/diofant/default.nix
@@ -5,9 +5,11 @@
 , isort
 , mpmath
 , numpy
+, pip
 , pythonOlder
 , scipy
 , setuptools-scm
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -24,7 +26,9 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     isort
+    pip
     setuptools-scm
+    wheel
   ];
 
   propagatedBuildInputs = [
