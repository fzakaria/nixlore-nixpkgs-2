From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] haxePackages.flixel-ui: init at 2.4.0
Date: Thu, 10 Mar 2022 17:34:14 +0000
Message-ID: <163583.patch.0f592ff9a790@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/0f592ff9a79029c60b5f6ffe9d043e01fdcce4b4
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 8e71e0353287..1537c8a54950 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -183,6 +183,16 @@ in
     };
   };
 
+  flixel-ui = buildHaxeLib {
+    libname = "flixel-ui";
+    version = "2.4.0";
+    sha256 = "sha256-5oNeDQWkA8Sfrl+kEi7H2DLOc5N2DfbbcwiRw5DBSGw=";
+    meta = with lib; {
+      license = licenses.mit;
+      description = "UI library for Flixel";
+    };
+  };
+
   openfl = buildHaxeLib {
     libname = "openfl";
     version = "9.1.0";
