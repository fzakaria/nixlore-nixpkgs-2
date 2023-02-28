From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.cart: 1.2.1 -> 1.2.2
Date: Tue, 28 Feb 2023 08:02:45 +0000
Message-ID: <218758.patch.31b4cd4bcad5@nixpkgs.nixlore.dev>
In-Reply-To: <218758@nixpkgs.nixlore.dev>
References: <218758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218758/commits/31b4cd4bcad55c702f47a28019d4f5032e3200d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CybercentreCanada/cart/releases/tag/v1.2.2
---
 pkgs/development/python-modules/cart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cart/default.nix b/pkgs/development/python-modules/cart/default.nix
index 2671b2d4a2f8..a0541fc1467f 100644
--- a/pkgs/development/python-modules/cart/default.nix
+++ b/pkgs/development/python-modules/cart/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "cart";
-  version = "1.2.1";
+  version = "1.2.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "CybercentreCanada";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-PsdDlNhX0FbuwS5ZXk9P98DjnzDGdigfnRwrdwYa4qY=";
+    hash = "sha256-0dHdXb4v92681xL21FsrIkNgNQ9R5ULV1lnSCITZzP8=";
   };
 
   propagatedBuildInputs = [
