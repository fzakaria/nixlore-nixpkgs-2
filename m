From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] emacs: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:15 +0000
Message-ID: <146601.patch.0cefc2f1a177@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/0cefc2f1a177795a7cedb30f6e39fc1b9c6f3112
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/applications/editors/emacs/elisp-packages/update-melpa | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-melpa b/pkgs/applications/editors/emacs/elisp-packages/update-melpa
index 5c636416a5e6..95c70797efc9 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-melpa
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-melpa
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell --show-trace ./updater-emacs.nix -i bash
+# shellcheck shell=bash
 
 SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
 
