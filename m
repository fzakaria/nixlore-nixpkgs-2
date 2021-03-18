From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] haxePackages.openfl: init at 9.1.0
Date: Thu, 18 Mar 2021 23:44:56 +0000
Message-ID: <116800.patch.3a3b2959ebe2@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/3a3b2959ebe2378b41027fb3c38895db6a651cdc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index bdc556b8b1b3..6f824ee622f1 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -128,7 +128,7 @@ let
       };
     };
 
-    lime = buildHaxeLib rec {
+    lime = buildHaxeLib {
       libname = "lime";
       version = "7.9.0";
       sha256 = "0n2qkvfbwgk35py26vlnmgga711x37rik32dca63jhh46j1m4h7d";
@@ -138,5 +138,15 @@ let
       };
     };
 
+    openfl = buildHaxeLib {
+      libname = "openfl";
+      version = "9.1.0";
+      sha256 = "0ri9s8d7973d2jz6alhl5i4fx4ijh0kb27mvapq28kf02sp8kgim";
+      meta = with lib; {
+        license = licenses.mit;
+        description = "Open Flash Library for fast 2D development";
+      };
+    };
+
   };
 in self
