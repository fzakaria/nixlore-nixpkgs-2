From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] haxePackages.newgrounds: init at 1.1.5
Date: Thu, 10 Mar 2022 17:34:15 +0000
Message-ID: <163583.patch.f3cfdfc88699@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/f3cfdfc886997c8c01ee6926bc7bcf1216a42eb9
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 1537c8a54950..d0182ad3f103 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -193,6 +193,16 @@ in
     };
   };
 
+  newgrounds = buildHaxeLib {
+    libname = "newgrounds";
+    version = "1.1.5";
+    sha256 = "sha256-Aqc6HYPva3YyerMLgC9tsAVO8DJrko/sWZbVFCfeAsE=";
+    meta = with lib; {
+      license = licenses.mit;
+      description = "Newgrounds API for haxe";
+    };
+  };
+
   openfl = buildHaxeLib {
     libname = "openfl";
     version = "9.1.0";
