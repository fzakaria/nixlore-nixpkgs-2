From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bup: add myself as maintainer
Date: Sat, 08 Jul 2023 12:10:38 +0000
Message-ID: <242264.patch.561f82f95172@nixpkgs.nixlore.dev>
In-Reply-To: <242264@nixpkgs.nixlore.dev>
References: <242264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242264/commits/561f82f95172f5c0a6d0c4d70fe50569ef24097c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 723e9a529a0cd123c98a24f42ec96d015626a8ea)
---
 pkgs/tools/backup/bup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
index 1ff7295df55d..88b3693d7e99 100644
--- a/pkgs/tools/backup/bup/default.nix
+++ b/pkgs/tools/backup/bup/default.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation {
     '';
 
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ rnhmjoj ];
   };
 }
