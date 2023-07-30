From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-slint: init at 2023-07-30
Date: Sun, 30 Jul 2023 17:34:47 +0000
Message-ID: <246224.patch.17164c91b1d4@nixpkgs.nixlore.dev>
In-Reply-To: <246224@nixpkgs.nixlore.dev>
References: <246224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246224/commits/17164c91b1d4d67f65a7a3e361a4aecf4e740871
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../tools/parsing/tree-sitter/grammars/default.nix   |  1 +
 .../tree-sitter/grammars/tree-sitter-slint.json      | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-slint.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index 68574a248b77..8abc5e05b3aa 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -80,6 +80,7 @@
   tree-sitter-scala = lib.importJSON ./tree-sitter-scala.json;
   tree-sitter-scheme = lib.importJSON ./tree-sitter-scheme.json;
   tree-sitter-scss = lib.importJSON ./tree-sitter-scss.json;
+  tree-sitter-slint = lib.importJSON ./tree-sitter-slint.json;
   tree-sitter-smithy = lib.importJSON ./tree-sitter-smithy.json;
   tree-sitter-solidity = lib.importJSON ./tree-sitter-solidity.json;
   tree-sitter-sparql = lib.importJSON ./tree-sitter-sparql.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-slint.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-slint.json
new file mode 100644
index 000000000000..ca3caa65962b
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-slint.json
@@ -0,0 +1,12 @@
+{
+  "url": "https://github.com/jrmoulton/tree-sitter-slint",
+  "rev": "00c8a2d3645766f68c0d0460086c0a994e5b0d85",
+  "date": "2023-07-30T19:29:26-02:00",
+  "path": "/nix/store/nvlvdv02wdy1dq4w19bvzq6nlkgvpj20-tree-sitter-slint",
+  "sha256": "sha256-R7VeGT8Bu3i6ZPUbjEm7sbGSLvK6x3DLz098hPuhgyQ=",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
+
