From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] ombi: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:09 +0000
Message-ID: <146601.patch.41cdf0a965a4@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/41cdf0a965a4964cc40b02c01dc4aaa3c690572f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/om/ombi/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/om/ombi/update.sh b/pkgs/by-name/om/ombi/update.sh
index 0a32e9b423cc..790b560aaac3 100755
--- a/pkgs/by-name/om/ombi/update.sh
+++ b/pkgs/by-name/om/ombi/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl gnused nix-prefetch jq
+# shellcheck shell=bash
 
 set -e
 
