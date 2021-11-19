From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] emacs: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:42 +0000
Message-ID: <146601.patch.0b6c61d2a932@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/0b6c61d2a932b13c41a05a619ecc51b4288c3d03
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/applications/editors/emacs/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/setup-hook.sh b/pkgs/applications/editors/emacs/setup-hook.sh
index 15b1840de2c1..7f1a7eef1aa2 100644
--- a/pkgs/applications/editors/emacs/setup-hook.sh
+++ b/pkgs/applications/editors/emacs/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 addToEmacsLoadPath() {
   local lispDir="$1"
   if [[ -d $lispDir && ${EMACSLOADPATH-} != *"$lispDir":* ]] ; then
