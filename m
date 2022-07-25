From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.vallox-websocket-api: 2.11.0 -> 2.12.0
Date: Mon, 25 Jul 2022 15:51:33 +0000
Message-ID: <182842.patch.b5c72110b652@nixpkgs.nixlore.dev>
In-Reply-To: <182842@nixpkgs.nixlore.dev>
References: <182842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182842/commits/b5c72110b652e6123b4eae5c95a6df682101e47b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vallox-websocket-api/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vallox-websocket-api/default.nix b/pkgs/development/python-modules/vallox-websocket-api/default.nix
index 53af2f0dd9fc..821dbb19e635 100644
--- a/pkgs/development/python-modules/vallox-websocket-api/default.nix
+++ b/pkgs/development/python-modules/vallox-websocket-api/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "vallox-websocket-api";
-  version = "2.11.0";
+  version = "2.12.0";
 
   disabled = pythonOlder "3.6";
 
@@ -19,8 +19,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "yozik04";
     repo = "vallox_websocket_api";
-    rev = version;
-    hash = "sha256-wZiPrPl9ESp43PFdRPvqB2nOg+ogfaArunZOR3Q9cvs=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Ibp+oAd6q8Vu9V+TaLzlPbWIDheFUjCyW83Hg4Ztw20=";
   };
 
   propagatedBuildInputs = [
