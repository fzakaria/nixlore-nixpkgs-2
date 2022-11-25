From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.torchinfo: 1.64 -> 1.7.1
Date: Fri, 25 Nov 2022 03:55:33 +0000
Message-ID: <202769.patch.1fe0e1abc45c@nixpkgs.nixlore.dev>
In-Reply-To: <202769@nixpkgs.nixlore.dev>
References: <202769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202769/commits/1fe0e1abc45cbffb5b18ce6cb0841d057950a4a5
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TylerYep/torchinfo/releases/tag/v1.7.1
https://github.com/TylerYep/torchinfo/releases/tag/v1.7.0
https://github.com/TylerYep/torchinfo/releases/tag/v1.6.6
https://github.com/TylerYep/torchinfo/releases/tag/v1.6.5
---
 pkgs/development/python-modules/torchinfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchinfo/default.nix b/pkgs/development/python-modules/torchinfo/default.nix
index c18f1c68be98..f751a046aeca 100644
--- a/pkgs/development/python-modules/torchinfo/default.nix
+++ b/pkgs/development/python-modules/torchinfo/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "torchinfo";
-  version = "1.64";
+  version = "1.7.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "TylerYep";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-gcl8RxCD017FP4LtB60WVtOh7jg2Otv/vNd9hKneEAU=";
+    hash = "sha256-jiQ24gx3N9djvTTB6IthzxcuGWX2/php0Up3IdEDvm8=";
   };
 
   propagatedBuildInputs = [
