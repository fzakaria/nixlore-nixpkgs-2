From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] spotify: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:27 +0000
Message-ID: <146601.patch.e61b13fb9bc3@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/e61b13fb9bc33129352c3c1148d9241dc4d18887
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/pl/plex-desktop/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/plex-desktop/update.sh b/pkgs/by-name/pl/plex-desktop/update.sh
index 433c8d062657..ecb2e00f25e5 100755
--- a/pkgs/by-name/pl/plex-desktop/update.sh
+++ b/pkgs/by-name/pl/plex-desktop/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p curl jq git gnused gnugrep
+# shellcheck shell=bash
 
 
 # executing this script without arguments will
