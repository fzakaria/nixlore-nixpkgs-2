From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] haxePackages.polymod: init at 1.5.2
Date: Thu, 10 Mar 2022 17:34:16 +0000
Message-ID: <163583.patch.c09396fc5a9e@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/c09396fc5a9e848288c3ae956ba97bc2197b9477
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index d0182ad3f103..3ac70867dbdf 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -193,6 +193,16 @@ in
     };
   };
 
+  polymod = buildHaxeLib {
+    libname = "polymod";
+    version = "1.5.2";
+    sha256 = "sha256-iKikj+KDg8qanuA+50cleKwXXsitNUY2sqhRCVMslAo=";
+    meta = with lib; {
+      license = licenses.mit;
+      description = "Atomic modding framework for Haxe games/apps";
+    };
+  };
+
   newgrounds = buildHaxeLib {
     libname = "newgrounds";
     version = "1.1.5";
