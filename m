From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] rime-data: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:42 +0000
Message-ID: <146601.patch.5257cc54d2ea@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/5257cc54d2eac29b152ebbeb0b18b15fbd9a6c06
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/ri/rime-data/generateFetchSchema.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/rime-data/generateFetchSchema.sh b/pkgs/by-name/ri/rime-data/generateFetchSchema.sh
index e7c05c410281..c5565365f1f0 100755
--- a/pkgs/by-name/ri/rime-data/generateFetchSchema.sh
+++ b/pkgs/by-name/ri/rime-data/generateFetchSchema.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p nix-prefetch-git -p jq
+# shellcheck shell=bash
 
 imlist=(
     array
