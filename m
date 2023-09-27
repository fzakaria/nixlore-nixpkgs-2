From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.aiomisc-pytest: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:11 +0000
Message-ID: <257527.patch.bb1c6e340af0@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/bb1c6e340af093e951fc897c717bdcf03fa13671
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomisc-pytest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiomisc-pytest/default.nix b/pkgs/development/python-modules/aiomisc-pytest/default.nix
index c3f720cdadeb..a9fd197d3b6c 100644
--- a/pkgs/development/python-modules/aiomisc-pytest/default.nix
+++ b/pkgs/development/python-modules/aiomisc-pytest/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     aiomisc
   ];
 
-  pythonImportsCheck = [
+  pythonImportsExtrasCheck = [
     "aiomisc_pytest"
   ];
 
