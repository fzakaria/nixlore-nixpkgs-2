From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xivlauncher: add sersorrel to maintainers
Date: Sun, 04 Sep 2022 12:02:17 +0000
Message-ID: <189719.patch.111bb01927a4@nixpkgs.nixlore.dev>
In-Reply-To: <189719@nixpkgs.nixlore.dev>
References: <189719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189719/commits/111bb01927a48a8b34039430996ed544d4ce4649
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ebafad7e76a58f4af0549b97d32bb781fd8a5233)
---
 pkgs/games/xivlauncher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index b13a1d19b1f5..9cb8fb331b72 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -67,7 +67,7 @@ in
       description = "Custom launcher for FFXIV";
       homepage = "https://github.com/goatcorp/FFXIVQuickLauncher";
       license = licenses.gpl3;
-      maintainers = with maintainers; [ ashkitten ];
+      maintainers = with maintainers; [ ashkitten sersorrel ];
       platforms = [ "x86_64-linux" ];
     };
   }
