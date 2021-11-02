From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: add Rukiza/tree-sitter-prolog
Date: Tue, 02 Nov 2021 02:34:34 +0000
Message-ID: <144184.patch.a38d77f89567@nixpkgs.nixlore.dev>
In-Reply-To: <144184@nixpkgs.nixlore.dev>
References: <144184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144184/commits/a38d77f895670f0e4e60093df98d1d1b058bca33
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix    |  1 +
 .../tree-sitter/grammars/tree-sitter-prolog.json      | 11 +++++++++++
 pkgs/development/tools/parsing/tree-sitter/update.nix |  4 ++++
 3 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-prolog.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index aa9329874360..b8d35a88c877 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -30,6 +30,7 @@
   tree-sitter-norg = (builtins.fromJSON (builtins.readFile ./tree-sitter-norg.json));
   tree-sitter-ocaml = (builtins.fromJSON (builtins.readFile ./tree-sitter-ocaml.json));
   tree-sitter-php = (builtins.fromJSON (builtins.readFile ./tree-sitter-php.json));
+  tree-sitter-prolog = (builtins.fromJSON (builtins.readFile ./tree-sitter-prolog.json));
   tree-sitter-python = (builtins.fromJSON (builtins.readFile ./tree-sitter-python.json));
   tree-sitter-ql = (builtins.fromJSON (builtins.readFile ./tree-sitter-ql.json));
   tree-sitter-regex = (builtins.fromJSON (builtins.readFile ./tree-sitter-regex.json));
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-prolog.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-prolog.json
new file mode 100644
index 000000000000..50e0139a3049
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-prolog.json
@@ -0,0 +1,11 @@
+{
+  "url": "https://github.com/Rukiza/tree-sitter-prolog",
+  "rev": "db66ca3f5b80e27a3328a8dcec828df93d7250a6",
+  "date": "2021-06-05T12:57:22+12:00",
+  "path": "/nix/store/namaxw9jb8qkdikcii4l8chwylvbnmxb-tree-sitter-prolog",
+  "sha256": "0dfly0faprcf2cfgi4xqv65fmyn5x7b68ip9bzcfv941y6r88yd8",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index bb1736b3ce71..cd0304f7695d 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -110,6 +110,10 @@ let
       orga = "ikatyang";
       repo = "tree-sitter-markdown";
     };
+    "tree-sitter-prolog" = {
+      orga = "Rukiza";
+      repo = "tree-sitter-prolog";
+    };
     "tree-sitter-rst" = {
       orga = "stsewd";
       repo = "tree-sitter-rst";
