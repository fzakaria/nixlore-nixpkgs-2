From: "Daniel Firth" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haxePackages.heaps: init at 1.9.1
Date: Sun, 26 Jun 2022 13:37:59 +0000
Message-ID: <179191.patch.411074a6ef78@nixpkgs.nixlore.dev>
In-Reply-To: <179191@nixpkgs.nixlore.dev>
References: <179191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179191/commits/411074a6ef78e464609f0fcd591a15aa972711a1
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 24ecc6362a39..bda390e255d8 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -66,6 +66,13 @@ let
       meta.description = "A Haxe Library for supporting different file formats";
     };
 
+    heaps = buildHaxeLib {
+      libname = "heaps";
+      version = "1.9.1";
+      sha256 = "sha256-i5EIKnph80eEEHvGXDXhIL4t4+RW7OcUV5zb2f3ItlI=";
+      meta.description = "The GPU Game Framework";
+    };
+
     hlopenal = buildHaxeLib {
       libname = "hlopenal";
       version = "1.5.0";
