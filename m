From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] wireguard-tools: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:12 +0000
Message-ID: <146601.patch.8266eeb48e0f@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/8266eeb48e0f423ceb935f84c5a19d3f082e1e28
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/wi/wireguard-tools/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/wireguard-tools/update.sh b/pkgs/by-name/wi/wireguard-tools/update.sh
index ae1819a986e8..76ac8b5a13f3 100755
--- a/pkgs/by-name/wi/wireguard-tools/update.sh
+++ b/pkgs/by-name/wi/wireguard-tools/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl gnused common-updater-scripts
+# shellcheck shell=bash
 
 set -eu -o pipefail
 
