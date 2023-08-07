From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ndspy: 4.0.0 -> 4.1.0
Date: Mon, 07 Aug 2023 16:19:37 +0000
Message-ID: <247764.patch.b4fa6048f84c@nixpkgs.nixlore.dev>
In-Reply-To: <247764@nixpkgs.nixlore.dev>
References: <247764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247764/commits/b4fa6048f84c1db30e2ba56806f789a620a8cdbc
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ndspy/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ndspy/default.nix b/pkgs/development/python-modules/ndspy/default.nix
index 1fb330213888..dbdce14ae1f4 100644
--- a/pkgs/development/python-modules/ndspy/default.nix
+++ b/pkgs/development/python-modules/ndspy/default.nix
@@ -1,14 +1,13 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, crcmod
 , pytestCheckHook
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "ndspy";
-  version = "4.0.0";
+  version = "4.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -17,13 +16,9 @@ buildPythonPackage rec {
     owner = "RoadrunnerWMC";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0x3sp10had1mq192m7kgjivvs8kpjagxjgj9d4z95dfjhzzbjh70";
+    hash = "sha256-V7phRZCA0WbUpYLgS/4nJbje/JM61RksDUZQ2pnbQyU=";
   };
 
-  propagatedBuildInputs = [
-    crcmod
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
