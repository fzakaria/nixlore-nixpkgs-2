From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wakeonlan: add note to rename.nix
Date: Sun, 10 Oct 2021 16:52:19 +0000
Message-ID: <141194.patch.9aae71379d4e@nixpkgs.nixlore.dev>
In-Reply-To: <141194@nixpkgs.nixlore.dev>
References: <141194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141194/commits/9aae71379d4e07a7ab4be4c8cfcae5e63252fe95
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/rename.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 4db6efb75d82..66546139f725 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -79,6 +79,7 @@ with lib;
         The hidepid module was removed, since the underlying machinery
         is broken when using cgroups-v2.
     '')
+    (mkRemovedOptionModule ["services" "wakeonlan"] "This module was removed in favor of enabling it with networking.interfaces.<name>.wakeOnLan")
 
     # Do NOT add any option renames here, see top of the file
   ];
