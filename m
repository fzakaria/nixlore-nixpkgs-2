From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] haxePackages.flixel-addons: init at 2.9.0
Date: Thu, 18 Mar 2021 23:44:58 +0000
Message-ID: <116800.patch.dff582044f3b@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/dff582044f3b1c95e23e09f8582115d6b9077c94
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 593934d7d0d8..fb1ff9529edc 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -158,5 +158,15 @@ let
       };
     };
 
+    flixel-addons = buildHaxeLib {
+      libname = "flixel-addons";
+      version = "2.9.0";
+      sha256 = "1zz1pcp20j3r87m0laq32dg0708kir3188dpgpx7c3c3mmxlw6sp";
+      meta = with lib; {
+        license = licenses.mit;
+        description = "Set of useful, but optional classes for HaxeFlixel created by the community";
+      };
+    };
+
   };
 in self
