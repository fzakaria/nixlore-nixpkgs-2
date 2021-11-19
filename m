From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] graalvm: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:44 +0000
Message-ID: <146601.patch.4ec2b4b18bd6@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/4ec2b4b18bd6a6e89a731bfececfc15f43112390
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/development/compilers/graalvm/community-edition/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/graalvm/community-edition/update.sh b/pkgs/development/compilers/graalvm/community-edition/update.sh
index 20a4bdd65892..0ec69a7feea0 100755
--- a/pkgs/development/compilers/graalvm/community-edition/update.sh
+++ b/pkgs/development/compilers/graalvm/community-edition/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p coreutils curl.out nix jq gnused -i bash
+# shellcheck shell=bash
 
 # Usage:
 # ./update.sh [PRODUCT]
