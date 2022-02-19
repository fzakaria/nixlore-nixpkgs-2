From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Remove exceptions
Date: Sat, 19 Feb 2022 23:46:58 +0000
Message-ID: <160978.patch.0a63a38a4bed@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978/commits/0a63a38a4bede865a7a70ed4505f080d612c713f
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/exceptions.txt        | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/exceptions.txt

diff --git a/pkgs/applications/editors/vscode/extensions/exceptions.txt b/pkgs/applications/editors/vscode/extensions/exceptions.txt
deleted file mode 100644
index dbaad8910ead..000000000000
--- a/pkgs/applications/editors/vscode/extensions/exceptions.txt
+++ /dev/null
@@ -1,13 +0,0 @@
-# todo walk through these
-
-eugleo.magic-racket -> evzen-wybitul.magic-racket
-elixir-lsp.vscode-elixir-ls -> removed, it was a duplicate of JakeBecker.elixir-ls
-
-jpoissonnier.vscode-styled-components doesn't exist, moving to styled-components.vscode-styled-components
-
-why is this even here:
-llvm-org.lldb-vscode = llvmPackages_8.lldb
-
-ms-vscode.go -> should be an alias for golang.go
-
-# licenses: some are missing and will need to be added
