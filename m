From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] haxePackages.flixel: init at 4.8.1
Date: Thu, 18 Mar 2021 23:44:57 +0000
Message-ID: <116800.patch.f5989e05287f@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/f5989e05287fa189664f020be180236bbb0f0bd7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 6f824ee622f1..593934d7d0d8 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -148,5 +148,15 @@ let
       };
     };
 
+    flixel = buildHaxeLib {
+      libname = "flixel";
+      version = "4.8.1";
+      sha256 = "1m7l92xg6nndy7m98yfmcrsqvd2rhafckx1xbv0im69y823c27a3";
+      meta = with lib; {
+        license = licenses.mit;
+        description = "2D game engine based on OpenFL that delivers cross-platform games";
+      };
+    };
+
   };
 in self
