From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] haxePackages.flixel-ui: init at 2.3.3
Date: Thu, 18 Mar 2021 23:44:59 +0000
Message-ID: <116800.patch.cec1002ee184@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800/commits/cec1002ee18447112fd050fa47e6d79584e2f519
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index fb1ff9529edc..9d8b3e3e9b96 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -168,5 +168,15 @@ let
       };
     };
 
+    flixel-ui = buildHaxeLib {
+      libname = "flixel-ui";
+      version = "2.3.3";
+      sha256 = "1xrsjzcg1wv7j9fbifcg5v9zvfr1vhs0spar8nmi86liiqv1iwka";
+      meta = with lib; {
+        license = licenses.mit;
+        description = "UI library for Flixel";
+      };
+    };
+
   };
 in self
