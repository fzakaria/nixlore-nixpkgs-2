From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] wpscan: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:13 +0000
Message-ID: <146601.patch.406582905216@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/4065829052165dea447201750c2af2910719eabe
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/wp/wpscan/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wp/wpscan/update.sh b/pkgs/by-name/wp/wpscan/update.sh
index c30cc62e5296..b39eec13d9cc 100755
--- a/pkgs/by-name/wp/wpscan/update.sh
+++ b/pkgs/by-name/wp/wpscan/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p bash bundix bundler
+# shellcheck shell=bash
 
 set -e
 
