From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xivlauncher: remove ashkitten as maintainer
Date: Mon, 16 Jan 2023 05:02:43 +0000
Message-ID: <211029.patch.ec7196d02d58@nixpkgs.nixlore.dev>
In-Reply-To: <211029@nixpkgs.nixlore.dev>
References: <211029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211029/commits/ec7196d02d5803e8fe5bb0a3f442a8cb41d1d800
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested in https://github.com/NixOS/nixpkgs/pull/210737#issuecomment-1382894954

(cherry picked from commit 2556ba08eef139bc7f4d51b049f50320f5fa8568)
---
 pkgs/games/xivlauncher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index 89cf4a43f50c..1c6fda13da58 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -66,7 +66,7 @@ in
       description = "Custom launcher for FFXIV";
       homepage = "https://github.com/goatcorp/FFXIVQuickLauncher";
       license = licenses.gpl3;
-      maintainers = with maintainers; [ ashkitten sersorrel witchof0x20 ];
+      maintainers = with maintainers; [ sersorrel witchof0x20 ];
       platforms = [ "x86_64-linux" ];
       mainProgram = "XIVLauncher.Core";
     };
