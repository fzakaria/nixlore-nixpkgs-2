From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] gce: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:24 +0000
Message-ID: <146601.patch.ee7908da0a57@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/ee7908da0a57c11a7bf30808e22785aa30887064
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 nixos/maintainers/scripts/gce/create-gce.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
index 0eec4d041108..97740240e9d9 100755
--- a/nixos/maintainers/scripts/gce/create-gce.sh
+++ b/nixos/maintainers/scripts/gce/create-gce.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p google-cloud-sdk
+# shellcheck shell=bash
 
 set -euo pipefail
 
