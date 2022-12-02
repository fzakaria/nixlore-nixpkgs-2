From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyphen: fix pythonImportsCheck
Date: Fri, 02 Dec 2022 20:35:04 +0000
Message-ID: <204173.patch.44f39f4ac73f@nixpkgs.nixlore.dev>
In-Reply-To: <204173@nixpkgs.nixlore.dev>
References: <204173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204173/commits/44f39f4ac73f38fa4f2b7f1660d1cce49ca76179
X-GitHub-Login: fabaff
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
