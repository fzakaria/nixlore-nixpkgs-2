From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] [wip] categories: add `compiler`
Date: Sun, 07 May 2023 03:40:15 +0000
Message-ID: <230439.patch.2b3139b68757@nixpkgs.nixlore.dev>
In-Reply-To: <230439@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439/commits/2b3139b68757e493b6db5a8f0fc85267de4fdb84
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/categories-set.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/categories-set.nix b/maintainers/categories-set.nix
index 3942ef5f5097..ff0eda924a09 100644
--- a/maintainers/categories-set.nix
+++ b/maintainers/categories-set.nix
@@ -917,6 +917,16 @@ let
       '';
       relatedCategories = [ /* Always empty*/ ];
     };
+    compiler = {
+      name = "Compiler";
+      description = ''
+        A program that converts a source from a language to another, usually
+        from a higher, human-readable level to a lower, machine level.
+     '';
+      relatedCategories = [
+        allCategories.development
+      ];
+    };
   };
 
   allCategories = lib.foldl lib.recursiveUpdate {} [
