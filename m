From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.distorm3: re-enable python2 support
Date: Tue, 02 Aug 2022 09:25:48 +0000
Message-ID: <184782.patch.aef356c578ac@nixpkgs.nixlore.dev>
In-Reply-To: <184782@nixpkgs.nixlore.dev>
References: <184782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184782/commits/aef356c578ac51c1a44c0d38dc7d1a4aecb9119f
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distorm3/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/distorm3/default.nix b/pkgs/development/python-modules/distorm3/default.nix
index 715e8c357143..08be7587d2aa 100644
--- a/pkgs/development/python-modules/distorm3/default.nix
+++ b/pkgs/development/python-modules/distorm3/default.nix
@@ -10,8 +10,6 @@ buildPythonPackage rec {
   pname = "distorm3";
   version = "3.5.2";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "gdabah";
     repo = "distorm";
@@ -35,6 +33,6 @@ buildPythonPackage rec {
     description = "Disassembler library for x86/AMD64";
     homepage = "https://github.com/gdabah/distorm";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; [ fab emilytrau ];
   };
 }
