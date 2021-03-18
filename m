From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] haxePackages.lime: init at 7.9.0
Date: Thu, 18 Mar 2021 23:44:55 +0000
Message-ID: <116800.patch.9b16cea8b40f@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/9b16cea8b40f0fc9d6817e7cc86460658a04b2b4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index f1bb7d2a82a6..bdc556b8b1b3 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -128,5 +128,15 @@ let
       };
     };
 
+    lime = buildHaxeLib rec {
+      libname = "lime";
+      version = "7.9.0";
+      sha256 = "0n2qkvfbwgk35py26vlnmgga711x37rik32dca63jhh46j1m4h7d";
+      meta = with lib; {
+        license = licenses.mit;
+        description = "Flexible, lightweight layer for Haxe cross-platform developers";
+      };
+    };
+
   };
 in self
