From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] vscode: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:30 +0000
Message-ID: <146601.patch.4ac6df4c7964@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/4ac6df4c7964dbcd0becea5989701f8c159fae1c
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/applications/editors/vscode/update-vscodium.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
index 9527099dd307..7ff84da871c9 100755
--- a/pkgs/applications/editors/vscode/update-vscodium.sh
+++ b/pkgs/applications/editors/vscode/update-vscodium.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts
+# shellcheck shell=bash
 
 set -eou pipefail
 
