From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] haxePackages.hscript: init at 2.4.0
Date: Thu, 18 Mar 2021 23:44:54 +0000
Message-ID: <116800.patch.5f09862d1acd@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/5f09862d1acd3836cb08abeb574725b58102c4c3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index aef6e76e4f6a..f1bb7d2a82a6 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -117,5 +117,16 @@ let
         description = "Extern definitions for node.js 6.9";
       };
     };
+
+    hscript = buildHaxeLib {
+      libname = "hscript";
+      version = "2.4.0";
+      sha256 = "0qdxgqb75j1v125l9xavs1d32wwzi60rhfymngdhjqhdvq72bhxx";
+      meta = with lib; {
+        license = licenses.mit;
+        description = "Scripting engine for a subset of the Haxe language";
+      };
+    };
+
   };
 in self
