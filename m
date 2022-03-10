From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] haxePackages.hscript: init at 2.4.0
Date: Thu, 10 Mar 2022 17:34:09 +0000
Message-ID: <163583.patch.873d48ee93eb@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/873d48ee93eb8f7c6a13375604d051819e5c682d
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index e428b9ffd6be..2300afd65f40 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -152,4 +152,14 @@ in
         description = "Extern definitions for node.js 6.9";
       };
     };
+
+  hscript = buildHaxeLib {
+    libname = "hscript";
+    version = "2.4.0";
+    sha256 = "0qdxgqb75j1v125l9xavs1d32wwzi60rhfymngdhjqhdvq72bhxx";
+    meta = with lib; {
+      license = licenses.mit;
+      description = "Scripting engine for a subset of the Haxe language";
+    };
+  };
 }
