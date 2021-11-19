From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] cocoapods: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:49 +0000
Message-ID: <146601.patch.53694d1620c5@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/53694d1620c5b1dfa34111c68f76451b158a35b6
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/co/cocoapods/update | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cocoapods/update b/pkgs/by-name/co/cocoapods/update
index 66f6f7b66fd4..6fb6b672b7a3 100755
--- a/pkgs/by-name/co/cocoapods/update
+++ b/pkgs/by-name/co/cocoapods/update
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p bash bundix bundler
+# shellcheck shell=bash
 
 set -e
 
