From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] iosevka: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:39 +0000
Message-ID: <146601.patch.6757d4bbf607@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/6757d4bbf6075879386cba66c420719120541fbd
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/io/iosevka-bin/update-bin.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/io/iosevka-bin/update-bin.sh b/pkgs/by-name/io/iosevka-bin/update-bin.sh
index 287ca1cdade4..ee29a3421e09 100755
--- a/pkgs/by-name/io/iosevka-bin/update-bin.sh
+++ b/pkgs/by-name/io/iosevka-bin/update-bin.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p curl jq
+# shellcheck shell=bash
 
 set -euo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
