From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] SC2174
Date: Fri, 17 Dec 2021 23:53:26 +0000
Message-ID: <151143.patch.53c2e2a3ed0d@nixpkgs.nixlore.dev>
In-Reply-To: <151143@nixpkgs.nixlore.dev>
References: <151143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151143/commits/53c2e2a3ed0d9f9e76caaea6b631e792d1ea0074
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index b65b1b8f05a1..a83e32d4c869 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -1,5 +1,6 @@
 #! @shell@
-# shellcheck shell=bash
+# shellcheck shell=bash disable=SC2174
+# SC2174 warning: When used with (mkdir) -p, -m only applies to the deepest directory.
 
 targetRoot=/mnt-root
 console=tty1
