From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyphen: fix build
Date: Sat, 03 Dec 2022 01:23:23 +0000
Message-ID: <204213.patch.61093d22aaeb@nixpkgs.nixlore.dev>
In-Reply-To: <204213@nixpkgs.nixlore.dev>
References: <204213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204213/commits/61093d22aaebcbfc9ce518c6a26e9045cee762ba
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyphen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
index 65b88d5d611b..38dea54f9bae 100644
--- a/pkgs/development/python-modules/pyphen/default.nix
+++ b/pkgs/development/python-modules/pyphen/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   ];
 
   pythonImportsCheck = [
-    "ptpython"
+    "pyphen"
   ];
 
   meta = with lib; {
