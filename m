From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] vmware-horizon-client: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:32 +0000
Message-ID: <146601.patch.cf8535f3a944@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/cf8535f3a94431d24e327ffc7f836e2f82e01cf9
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/om/omnissa-horizon-client/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/update.sh b/pkgs/by-name/om/omnissa-horizon-client/update.sh
index bbda0fc1592d..8c99b0e3838c 100755
--- a/pkgs/by-name/om/omnissa-horizon-client/update.sh
+++ b/pkgs/by-name/om/omnissa-horizon-client/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p curl -p jq -p common-updater-scripts -i bash
+# shellcheck shell=bash
 set -e
 
 entryPointURL='https://customerconnect.omnissa.com/channel/public/api/v1.0/products/getRelatedDLGList?locale=en_US&category=desktop_end_user_computing&product=omnissa_horizon_clients&version=8&dlgType=PRODUCT_BINARY'
