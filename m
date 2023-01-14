From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xivlauncher: remove ashkitten as maintainer
Date: Sat, 14 Jan 2023 17:46:54 +0000
Message-ID: <210737.patch.2556ba08eef1@nixpkgs.nixlore.dev>
In-Reply-To: <210737@nixpkgs.nixlore.dev>
References: <210737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210737/commits/2556ba08eef139bc7f4d51b049f50320f5fa8568
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested in https://github.com/NixOS/nixpkgs/pull/210737#issuecomment-1382894954
---
 pkgs/games/xivlauncher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index 7e1645b8af0e..0fe7981f9651 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -62,7 +62,7 @@ in
       description = "Custom launcher for FFXIV";
       homepage = "https://github.com/goatcorp/FFXIVQuickLauncher";
       license = licenses.gpl3;
-      maintainers = with maintainers; [ ashkitten sersorrel witchof0x20 ];
+      maintainers = with maintainers; [ sersorrel witchof0x20 ];
       platforms = [ "x86_64-linux" ];
       mainProgram = "XIVLauncher.Core";
     };
