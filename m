From: "Justin Evankovich" <justinevankovich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Fix wording in nixos/modules/system/boot/stage-1-init.sh
Date: Sun, 06 Dec 2020 01:04:50 +0000
Message-ID: <106031.patch.7bb6c54b4f85@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031/commits/7bb6c54b4f858094c8db9d95f31d57ced1a6d5a8
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally described partition expansion as filesystem expansion

Co-authored-by: Samuel Dionne-Riel <samuel@dionne-riel.com>
---
 nixos/modules/system/boot/stage-1-init.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 43f1f0e701a5..c911b8f59044 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -355,7 +355,7 @@ mountFS() {
 
     checkFS "$device" "$fsType"
 
-    # Optionally expand the filesystem.
+    # Optionally expand the partition.
     case $options in
         *x-nixos.autoexpand*)
             # Given a device of /dev/disk/by-label/NIXOS_SD
