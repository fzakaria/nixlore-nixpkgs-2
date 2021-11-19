From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] plexamp: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:26 +0000
Message-ID: <146601.patch.bc9183f03033@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/bc9183f03033d0a8048353c2682d520ca7ebcf5f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/pl/plexamp/update-plexamp.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/plexamp/update-plexamp.sh b/pkgs/by-name/pl/plexamp/update-plexamp.sh
index ddd7abee3ca3..8075c4991b21 100755
--- a/pkgs/by-name/pl/plexamp/update-plexamp.sh
+++ b/pkgs/by-name/pl/plexamp/update-plexamp.sh
@@ -1,6 +1,7 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -p yq bash curl bc ripgrep
 #! nix-shell -i bash
+# shellcheck shell=bash
 
 set -Eeuxo pipefail
 
