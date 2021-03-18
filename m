From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] haxePackages.newgrounds: init at 1.1.4
Date: Thu, 18 Mar 2021 23:45:00 +0000
Message-ID: <116800.patch.c2cb37bc6353@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/c2cb37bc6353aed0534e8145ca4fa75b32043fdc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 9d8b3e3e9b96..d1081e8e86e6 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -178,5 +178,15 @@ let
       };
     };
 
+    newgrounds = buildHaxeLib {
+      libname = "newgrounds";
+      version = "1.1.4";
+      sha256 = "0lk4wiqj3k209qfxc1c6qs038m6a3hd1mhjk0z40y90r13n3hfzj";
+      meta = with lib; {
+        license = licenses.mit;
+        description = "Newgrounds API for haxe";
+      };
+    };
+
   };
 in self
