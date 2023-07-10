From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python310Packages.pyopnsense: add missing testtools dependency
Date: Mon, 10 Jul 2023 04:15:45 +0000
Message-ID: <242587.patch.ba4682c51d84@nixpkgs.nixlore.dev>
In-Reply-To: <242587@nixpkgs.nixlore.dev>
References: <242587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242587/commits/ba4682c51d846aecc8c2c07f3a7bae02ff44fed5
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopnsense/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyopnsense/default.nix b/pkgs/development/python-modules/pyopnsense/default.nix
index c7abf88c3da7..c6cbfd3c391d 100644
--- a/pkgs/development/python-modules/pyopnsense/default.nix
+++ b/pkgs/development/python-modules/pyopnsense/default.nix
@@ -8,6 +8,7 @@
 , pytestCheckHook
 , pythonOlder
 , requests
+, testtools
 }:
 
 buildPythonPackage rec {
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     mock
     pytest-cov
     pytestCheckHook
+    testtools
   ];
 
   pythonImportsCheck = [
