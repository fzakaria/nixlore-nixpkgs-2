From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars: Add tree-sitter-gitignore
Date: Mon, 26 Sep 2022 07:03:48 +0000
Message-ID: <192994.patch.58c3a79e8dea@nixpkgs.nixlore.dev>
In-Reply-To: <192994@nixpkgs.nixlore.dev>
References: <192994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192994/commits/58c3a79e8deab1dc112d2d6b68c2a97447a63145
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/tools/parsing/tree-sitter/update.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 81c9debe84b5..cc8c5b4a64f1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -347,6 +347,10 @@ let
       orga = "indoorvivants";
       repo = "tree-sitter-smithy";
     };
+    "tree-sitter-gitignore" = {
+      orga = "shunsambongi";
+      repo = "tree-sitter-gitignore";
+    };
   };
 
   allGrammars =
