From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update maintainers/scripts/instantiate-constitutents.sh
Date: Thu, 16 Mar 2023 20:45:47 +0000
Message-ID: <221540.patch.14fa36708fc6@nixpkgs.nixlore.dev>
In-Reply-To: <221540@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540/commits/14fa36708fc6b4a51b5c2ce0b848d97bc5eeafd5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 maintainers/scripts/instantiate-constitutents.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
index e021f919adfe..f452855c2ddf 100755
--- a/maintainers/scripts/instantiate-constitutents.sh
+++ b/maintainers/scripts/instantiate-constitutents.sh
@@ -11,7 +11,7 @@ set -euo pipefail
 #   make -j32 -f <(instantiate-constitutents.sh '<nixpkgs/nixos/release-small.nix>' tested 'supportedSystems = ["x86_64-linux"];')
 
 if [ ! "$#" -eq 3 ]; then
-    cat << EOF
+    cat << 'EOF'
     This script expects three arguments:
     1. A nix expression to instantiate (e.g. `<nixpkgs/nixos/release-small.nix>`)
     2. The name of the Hydra jobset attr within (1) (e.g. `tested`)
