From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iosevka-comfy: document font families better
Date: Fri, 28 Apr 2023 11:50:13 +0000
Message-ID: <228724.patch.11da3298d6b9@nixpkgs.nixlore.dev>
In-Reply-To: <228724@nixpkgs.nixlore.dev>
References: <228724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228724/commits/11da3298d6b925bf5ad9419a6b740fc1f5cf0908
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/comfy.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
index 8f4e0464032d..40b1df8aab57 100644
--- a/pkgs/data/fonts/iosevka/comfy.nix
+++ b/pkgs/data/fonts/iosevka/comfy.nix
@@ -2,18 +2,19 @@
 
 let
   sets = [
-    # The compact, sans-serif set:
-    "comfy"
-    "comfy-fixed"
-    "comfy-duo"
-    # The compact, serif set:
-    "comfy-motion"
-    "comfy-motion-fixed"
-    "comfy-motion-duo"
-    # The wide, sans-serif set:
-    "comfy-wide"
-    "comfy-wide-fixed"
-    "comfy-wide-duo"
+    # Family                  | Shapes | Spacing | Style      | Ligatures |
+    # ------------------------+--------+---------+------------+-----------|
+    "comfy"                   # Sans   | Compact | Monospaced | Yes       |
+    "comfy-fixed"             # Sans   | Compact | Monospaced | No        |
+    "comfy-duo"               # Sans   | Compact | Duospaced  | Yes       |
+    # ------------------------+--------+---------+------------+-----------|
+    "comfy-motion"            # Slab   | Compact | Monospaced | Yes       |
+    "comfy-motion-fixed"      # Slab   | Compact | Monospaced | No        |
+    "comfy-motion-duo"        # Slab   | Compact | Duospaced  | Yes       |
+    # ------------------------+--------+---------+------------+-----------|
+    "comfy-wide"              # Sans   | Wide    | Monospaced | Yes       |
+    "comfy-wide-fixed"        # Sans   | Wide    | Monospaced | No        |
+    "comfy-wide-duo"          # Sans   | Wide    | Duospaced  | Yes       |
   ];
   version = "1.1.0";
   src = fetchFromSourcehut {
