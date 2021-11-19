From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] linode-cli: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:14 +0000
Message-ID: <146601.patch.3f5d8cd08caa@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/3f5d8cd08caa6aa3d9ad7d034d0aac89b06a923e
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/li/linode-cli/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/linode-cli/update.sh b/pkgs/by-name/li/linode-cli/update.sh
index 8bd0bfe8602e..712f5b1c01ba 100755
--- a/pkgs/by-name/li/linode-cli/update.sh
+++ b/pkgs/by-name/li/linode-cli/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl gnugrep gnused jq yq-go
+# shellcheck shell=bash
 
 set -x -eu -o pipefail
 
