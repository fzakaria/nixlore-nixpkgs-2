From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xivlauncher: set meta.mainProgram
Date: Tue, 01 Nov 2022 22:19:42 +0000
Message-ID: <199054.patch.216ee67d2052@nixpkgs.nixlore.dev>
In-Reply-To: <199054@nixpkgs.nixlore.dev>
References: <199054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199054/commits/216ee67d20523fc4b1582ccb9c71e4d8a551dd32
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xivlauncher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index 0befbd2809f5..a0fe6ab09f70 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -71,5 +71,6 @@ in
       license = licenses.gpl3;
       maintainers = with maintainers; [ ashkitten sersorrel ];
       platforms = [ "x86_64-linux" ];
+      mainProgram = "XIVLauncher.Core";
     };
   }
