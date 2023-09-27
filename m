From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.pytest-bdd: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:46 +0000
Message-ID: <257527.patch.aa1246544e04@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/aa1246544e049d7ae8e1842a3ed9e7bff6ee2ae5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-bdd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-bdd/default.nix b/pkgs/development/python-modules/pytest-bdd/default.nix
index b5b558a0faf5..1cca3d008d78 100644
--- a/pkgs/development/python-modules/pytest-bdd/default.nix
+++ b/pkgs/development/python-modules/pytest-bdd/default.nix
@@ -57,7 +57,7 @@ buildPythonPackage rec {
     export PATH=$PATH:$out/bin
   '';
 
-  pythonImportsCheck = [
+  pythonImportsExtrasCheck = [
     "pytest_bdd"
   ];
 
