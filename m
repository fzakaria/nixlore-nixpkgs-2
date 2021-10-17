From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] python3Packages.httpx: 0.20.0 -> 0.21.1
Date: Sun, 17 Oct 2021 11:01:14 +0000
Message-ID: <141974.patch.a10d84d0fac5@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974/commits/a10d84d0fac558c69cd15ae3bbfffbd2ff737dc2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
index caeffd05a466..04991b1a4750 100644
--- a/pkgs/development/python-modules/httpx/default.nix
+++ b/pkgs/development/python-modules/httpx/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "httpx";
-  version = "0.20.0";
+  version = "0.21.1";
 
   disabled = pythonOlder "3.6";
 
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "encode";
     repo = pname;
     rev = version;
-    sha256 = "sha256-j9dX2N29vRdi7RAkCiWqec3ztiUW2u+Bi44QUucUqs8=";
+    sha256 = "sha256-ayhLP+1hPWAx2ds227CKp5cebVkD5B2Z59L+3dzdINc=";
   };
 
   propagatedBuildInputs = [
