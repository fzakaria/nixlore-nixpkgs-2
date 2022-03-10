From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] haxePackages.flixel: init at 4.11.0
Date: Thu, 10 Mar 2022 17:34:12 +0000
Message-ID: <163583.patch.8ac995992e22@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/8ac995992e22c363cc71dc8624959b20a6ef941a
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 5b21e0836401..0c556a5d0496 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -163,6 +163,15 @@ in
     };
   };
 
+  flixel = buildHaxeLib {
+    libname = "flixel";
+    version = "4.11.0";
+    sha256 = "sha256-xgiBzXu+ieXbT8nxRuEqft3p4sYTOF+weQqzcYsf+o0=";
+    meta = with lib; {
+      license = licenses.mit;
+      description = "2D game engine based on OpenFL that delivers cross-platform games";
+    };
+  };
 
   openfl = buildHaxeLib {
     libname = "openfl";
