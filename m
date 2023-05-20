From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocf-resource-agents: Add maintainer tmarkus
Date: Sat, 20 May 2023 12:07:42 +0000
Message-ID: <233009.patch.175f965c1407@nixpkgs.nixlore.dev>
In-Reply-To: <233009@nixpkgs.nixlore.dev>
References: <233009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233009/commits/175f965c14078afd9d1aa23845e7a072ff8b45b1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ocf-resource-agents/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/ocf-resource-agents/default.nix b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
index e0a5301ff35e..65591be61122 100644
--- a/pkgs/os-specific/linux/ocf-resource-agents/default.nix
+++ b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
@@ -57,7 +57,7 @@ let
       description = "Combined repository of OCF agents from the RHCS and Linux-HA projects";
       license = licenses.gpl2Plus;
       platforms = platforms.linux;
-      maintainers = with maintainers; [ ryantm astro ];
+      maintainers = with maintainers; [ ryantm astro tmarkus ];
     };
   };
 
