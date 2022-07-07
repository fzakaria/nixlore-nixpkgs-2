From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-sitter-protobuf: init at 5aef38d
Date: Thu, 07 Jul 2022 21:31:11 +0000
Message-ID: <180588.patch.b732260f4d87@nixpkgs.nixlore.dev>
In-Reply-To: <180588@nixpkgs.nixlore.dev>
References: <180588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180588/commits/b732260f4d8776578312452d061856b7c0fa8da9
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix    |  1 +
 .../tree-sitter/grammars/tree-sitter-protobuf.json    | 11 +++++++++++
 pkgs/development/tools/parsing/tree-sitter/update.nix |  4 ++++
 3 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-protobuf.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index 37f6794bc281..3780cc403dee 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -63,6 +63,7 @@
   tree-sitter-php = lib.importJSON ./tree-sitter-php.json;
   tree-sitter-pioasm = lib.importJSON ./tree-sitter-pioasm.json;
   tree-sitter-prisma = lib.importJSON ./tree-sitter-prisma.json;
+  tree-sitter-protobuf = lib.importJSON ./tree-sitter-protobuf.json;
   tree-sitter-pug = lib.importJSON ./tree-sitter-pug.json;
   tree-sitter-python = lib.importJSON ./tree-sitter-python.json;
   tree-sitter-ql = lib.importJSON ./tree-sitter-ql.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-protobuf.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-protobuf.json
new file mode 100644
index 000000000000..782c1976a136
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-protobuf.json
@@ -0,0 +1,11 @@
+{
+  "url": "https://github.com/yusdacra/tree-sitter-protobuf",
+  "rev": "5aef38d655f76a6b0d172340eed3766c93b3124c",
+  "date": "2021-08-22T19:21:20+03:00",
+  "path": "/nix/store/hhcv3vn8yahmqjsgyhgmwfglkyp144fy-tree-sitter-protobuf",
+  "sha256": "0cj3352xkp001hzpl19rnmvibl9j4jm2xd46msafjlqi0908vkl7",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 1366f0c57f4d..b2830fad5461 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -322,6 +322,10 @@ let
       orga = "victorhqc";
       repo = "tree-sitter-prisma";
     };
+    "tree-sitter-protobuf" = {
+      orga = "yusdacra";
+      repo = "tree-sitter-protobuf";
+    };
     "tree-sitter-org-nvim" = {
       orga = "milisims";
       repo = "tree-sitter-org";
