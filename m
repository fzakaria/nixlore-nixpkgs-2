From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] lvm2: add myself as maintainer
Date: Sun, 12 Jul 2020 21:16:03 +0000
Message-ID: <93024.patch.33030f1bd2d8@nixpkgs.nixlore.dev>
In-Reply-To: <93024@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024/commits/33030f1bd2d8b451eec5fabd2208a1381bf7d2d4
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index ee1d95bf0bd3..a068de6a81d1 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -89,6 +89,6 @@ in
     description = "Tools to support Logical Volume Management (LVM) on Linux";
     platforms = platforms.linux;
     license = with licenses; [ gpl2 bsd2 lgpl21 ];
-    maintainers = with maintainers; [ raskin ];
+    maintainers = with maintainers; [ raskin ajs124 ];
   };
 }
