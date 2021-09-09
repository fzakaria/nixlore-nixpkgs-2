From: "nixbitcoin" <nixbitcoin@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] btcpayserver & nbxplorer: fix update script
Date: Thu, 09 Sep 2021 14:29:26 +0000
Message-ID: <137185.patch.1b48ed22795c@nixpkgs.nixlore.dev>
In-Reply-To: <137185@nixpkgs.nixlore.dev>
References: <137185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137185/commits/1b48ed22795ce4efa3bae9e1ca0cbf8ec48abb6d
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to https://github.com/NixOS/nixpkgs/pull/137002
---
 pkgs/applications/blockchains/nbxplorer/util/update-common.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/nbxplorer/util/update-common.sh b/pkgs/applications/blockchains/nbxplorer/util/update-common.sh
index a9912b8b368c..ed5076222405 100755
--- a/pkgs/applications/blockchains/nbxplorer/util/update-common.sh
+++ b/pkgs/applications/blockchains/nbxplorer/util/update-common.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils curl jq common-updater-scripts dotnet-sdk_3 git gnupg
+#!nix-shell -i bash -p coreutils curl jq common-updater-scripts dotnet-sdk_3 git gnupg nix
 set -euo pipefail
 
 # This script uses the following env vars:
