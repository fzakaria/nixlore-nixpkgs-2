From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcstatus: 9.0.4 -> 9.1.0
Date: Sun, 08 May 2022 05:17:46 +0000
Message-ID: <172030.patch.6220a45fdb50@nixpkgs.nixlore.dev>
In-Reply-To: <172030@nixpkgs.nixlore.dev>
References: <172030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172030/commits/6220a45fdb50dd733212a1a79a62eab1580b1324
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/py-mine/mcstatus/releases/tag/v9.1.0
---
 pkgs/development/python-modules/mcstatus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcstatus/default.nix b/pkgs/development/python-modules/mcstatus/default.nix
index f2745bf3f6f8..9adbbf5e5d3c 100644
--- a/pkgs/development/python-modules/mcstatus/default.nix
+++ b/pkgs/development/python-modules/mcstatus/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "mcstatus";
-  version = "9.0.4";
+  version = "9.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "py-mine";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-h5pPtzs04TDqOkDFBpcn6faFN4sz/nEMsjjiH7mTEH0=";
+    hash = "sha256-qKQs0uGPMUtueOryVzFk37Th+N9vmApr/IzJ6jZI2Ic=";
   };
 
   nativeBuildInputs = [
