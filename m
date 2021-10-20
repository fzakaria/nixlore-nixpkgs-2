From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] graalvm-ce: add missing gnused to update.sh
Date: Wed, 20 Oct 2021 17:20:30 +0000
Message-ID: <142388.patch.19e8890e5f86@nixpkgs.nixlore.dev>
In-Reply-To: <142388@nixpkgs.nixlore.dev>
References: <142388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142388/commits/19e8890e5f8667f20b462287c8772bfd3328f656
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/community-edition/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/update.sh b/pkgs/development/compilers/graalvm/community-edition/update.sh
index 391263732ed6..9b54faa87e84 100755
--- a/pkgs/development/compilers/graalvm/community-edition/update.sh
+++ b/pkgs/development/compilers/graalvm/community-edition/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -p curl -i bash coreutils nix curl jq
+#!nix-shell -p curl -i bash coreutils nix curl jq gnused
 
 set -eou pipefail
 
