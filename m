From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] vscode: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:20 +0000
Message-ID: <146601.patch.f341bc6eb539@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/f341bc6eb539082bafaaa959509e338d8c557a6f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/applications/editors/vscode/update-vscode.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
index 5c07cd0a83bd..b7b4e46739bd 100755
--- a/pkgs/applications/editors/vscode/update-vscode.sh
+++ b/pkgs/applications/editors/vscode/update-vscode.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #!nix-shell -i bash -p bash curl gawk gnugrep gnused jq nix nix-prefetch nix-prefetch-scripts common-updater-scripts
+# shellcheck shell=bash
 
 # Script to automatically fetch latest vscode
 
