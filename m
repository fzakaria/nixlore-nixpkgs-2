From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] haxePackages.lime: init at 7.9.0
Date: Thu, 10 Mar 2022 17:34:10 +0000
Message-ID: <163583.patch.1796140fcdf9@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/1796140fcdf9d0478a97c19cb19593e57faf8bb3
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 2300afd65f40..ba4709f58b30 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -162,4 +162,14 @@ in
       description = "Scripting engine for a subset of the Haxe language";
     };
   };
+
+  lime = buildHaxeLib rec {
+    libname = "lime";
+    version = "7.9.0";
+    sha256 = "0n2qkvfbwgk35py26vlnmgga711x37rik32dca63jhh46j1m4h7d";
+    meta = with lib; {
+      license = licenses.mit;
+      description = "Flexible, lightweight layer for Haxe cross-platform developers";
+    };
+  };
 }
