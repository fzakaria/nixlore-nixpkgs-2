From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] [wip] categories: add `assembler`
Date: Sun, 07 May 2023 03:40:16 +0000
Message-ID: <230439.patch.28f6c0b21a71@nixpkgs.nixlore.dev>
In-Reply-To: <230439@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439/commits/28f6c0b21a712260160e1ae2f4a6e42a013fcee4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/categories-set.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/categories-set.nix b/maintainers/categories-set.nix
index ff0eda924a09..b2ad125eaa95 100644
--- a/maintainers/categories-set.nix
+++ b/maintainers/categories-set.nix
@@ -917,6 +917,16 @@ let
       '';
       relatedCategories = [ /* Always empty*/ ];
     };
+    assembler = {
+      name = "Assembler";
+      description = ''
+        A program that converts files written in assembly language to binary
+        code.
+      '';
+      relatedCategories = [
+        allCategories.compiler
+      ];
+    };
     compiler = {
       name = "Compiler";
       description = ''
