From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ethercalc: generate node-packages with nodejs_18
Date: Sun, 01 Oct 2023 15:44:52 +0000
Message-ID: <258427.patch.d1a43bd6c317@nixpkgs.nixlore.dev>
In-Reply-To: <258427@nixpkgs.nixlore.dev>
References: <258427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258427/commits/d1a43bd6c317339784a928256e39597e16630f06
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/ethercalc/generate.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/ethercalc/generate.sh b/pkgs/servers/web-apps/ethercalc/generate.sh
index d87c9b93966b..e8fc5535676c 100755
--- a/pkgs/servers/web-apps/ethercalc/generate.sh
+++ b/pkgs/servers/web-apps/ethercalc/generate.sh
@@ -9,7 +9,7 @@ set -euo pipefail
 cd -- "$(dirname -- "$BASH_SOURCE[0]")"
 
 node2nix \
-     --nodejs-14 \
+     --nodejs-18 \
      --input node-packages.json \
      --output node-packages-generated.nix \
      --composition node-packages.nix \
