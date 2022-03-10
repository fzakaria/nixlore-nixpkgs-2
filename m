From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] haxePackages.flixel-addons: init at 2.11.0
Date: Thu, 10 Mar 2022 17:34:13 +0000
Message-ID: <163583.patch.7aa496fe55f3@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/7aa496fe55f338dff2d531751d724b12bdde873a
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 0c556a5d0496..8e71e0353287 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -173,6 +173,16 @@ in
     };
   };
 
+  flixel-addons = buildHaxeLib {
+    libname = "flixel-addons";
+    version = "2.11.0";
+    sha256 = "sha256-mRKpLzhlh1UXxIdg1/a0NTVzriNEW1wsSirL1UOkvAI=";
+    meta = with lib; {
+      license = licenses.mit;
+      description = "Set of useful, but optional classes for HaxeFlixel created by the community";
+    };
+  };
+
   openfl = buildHaxeLib {
     libname = "openfl";
     version = "9.1.0";
