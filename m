From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] linkerd: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:17 +0000
Message-ID: <146601.patch.0fe1e4cf97f6@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/0fe1e4cf97f69096dbf8f0f90f4415044d159b59
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/applications/networking/cluster/linkerd/update-edge.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/linkerd/update-edge.sh b/pkgs/applications/networking/cluster/linkerd/update-edge.sh
index f9d9569b3812..e9d3db6d4d6a 100755
--- a/pkgs/applications/networking/cluster/linkerd/update-edge.sh
+++ b/pkgs/applications/networking/cluster/linkerd/update-edge.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl gnugrep gnused jq
+# shellcheck shell=bash
 
 set -x -eu -o pipefail
 
