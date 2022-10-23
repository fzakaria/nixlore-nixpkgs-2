From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xivlauncher: set meta.mainProgram
Date: Sun, 23 Oct 2022 20:52:17 +0000
Message-ID: <197431.patch.0b9ef60d38ba@nixpkgs.nixlore.dev>
In-Reply-To: <197431@nixpkgs.nixlore.dev>
References: <197431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197431/commits/0b9ef60d38ba4f2731be07c2b6fe700285cc189c
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xivlauncher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index f9444f1c519c..0bd586d458c2 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -68,5 +68,6 @@ in
       license = licenses.gpl3;
       maintainers = with maintainers; [ ashkitten sersorrel ];
       platforms = [ "x86_64-linux" ];
+      mainProgram = "XIVLauncher.Core";
     };
   }
