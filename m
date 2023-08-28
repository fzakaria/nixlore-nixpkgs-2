From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yuzu: add missing unzip tool
Date: Mon, 28 Aug 2023 14:18:44 +0000
Message-ID: <251979.patch.40c633b4556b@nixpkgs.nixlore.dev>
In-Reply-To: <251979@nixpkgs.nixlore.dev>
References: <251979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251979/commits/40c633b4556beb863e0f8790b84561cd4307aa9d
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/yuzu/update.sh b/pkgs/applications/emulators/yuzu/update.sh
index 0fcb52417351b..ad34bfee3d6b3 100755
--- a/pkgs/applications/emulators/yuzu/update.sh
+++ b/pkgs/applications/emulators/yuzu/update.sh
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i bash -p nix nix-prefetch-git gnutar curl jq
+#! nix-shell -i bash -p nix nix-prefetch-git gnutar curl jq unzip
 
 set -euo pipefail
 
