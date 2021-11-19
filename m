From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] wiktionary: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:05 +0000
Message-ID: <146601.patch.768226304ef1@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/768226304ef1588284d58512f6591bad8b351103
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/servers/dict/wiktionary/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/dict/wiktionary/update.sh b/pkgs/servers/dict/wiktionary/update.sh
index ff5e0fc3551a..a2890b53f8f3 100755
--- a/pkgs/servers/dict/wiktionary/update.sh
+++ b/pkgs/servers/dict/wiktionary/update.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p common-updater-scripts python3
+# shellcheck shell=bash
 
 set -ueo pipefail
 
