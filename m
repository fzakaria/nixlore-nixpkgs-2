From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.glymur: 0.12.4 -> 0.12.5
Date: Sun, 07 May 2023 11:13:29 +0000
Message-ID: <230499.patch.1680f944a435@nixpkgs.nixlore.dev>
In-Reply-To: <230499@nixpkgs.nixlore.dev>
References: <230499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230499/commits/1680f944a4357f4a46356ee39b6cc2df238f22d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/quintusdias/glymur/blob/v0.12.5/CHANGES.txt
---
 pkgs/development/python-modules/glymur/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glymur/default.nix b/pkgs/development/python-modules/glymur/default.nix
index da240ce3f9d5..ed19595cc6bb 100644
--- a/pkgs/development/python-modules/glymur/default.nix
+++ b/pkgs/development/python-modules/glymur/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "glymur";
-  version = "0.12.4";
+  version = "0.12.5";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "quintusdias";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-H7aA1nHd8JI3+4dzZhu+GOv/0Y2KRdDkn6Fvc76ny/A=";
+    hash = "sha256-9NMSAt5yFRnlCUDP37/ozhDsS8FTdRkfjUz8kQwWzVc=";
   };
 
   nativeBuildInputs = [
