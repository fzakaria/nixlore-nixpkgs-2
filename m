From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] boundary: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:11 +0000
Message-ID: <146601.patch.7dd42375d7bb@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/7dd42375d7bb88c9d095f185da3666c4c05fe3a5
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/bo/boundary/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/boundary/update.sh b/pkgs/by-name/bo/boundary/update.sh
index a163881d604c..650c1101e177 100644
--- a/pkgs/by-name/bo/boundary/update.sh
+++ b/pkgs/by-name/bo/boundary/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl gnused gawk nix-prefetch
+# shellcheck shell=bash
 
 set -euo pipefail
 
