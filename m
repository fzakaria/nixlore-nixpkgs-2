From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.m2crypto: add changelog to meta
Date: Fri, 18 Aug 2023 20:22:26 +0000
Message-ID: <250027.patch.fa32ad6b4589@nixpkgs.nixlore.dev>
In-Reply-To: <250027@nixpkgs.nixlore.dev>
References: <250027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250027/commits/fa32ad6b4589cee589a2632226e851c004a27a39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/m2crypto/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index 350f081db8ba..84d28b815dea 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -10,8 +10,8 @@
 
 
 buildPythonPackage rec {
-  version = "0.38.0";
   pname = "M2Crypto";
+  version = "0.38.0";
 
   src = fetchPypi {
     inherit pname version;
@@ -47,6 +47,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A Python crypto and SSL toolkit";
     homepage = "https://gitlab.com/m2crypto/m2crypto";
+    changelog = "https://gitlab.com/m2crypto/m2crypto/-/blob/${version}/CHANGES";
     license = licenses.mit;
     maintainers = with maintainers; [ andrew-d ];
   };
