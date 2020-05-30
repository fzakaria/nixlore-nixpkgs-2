From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft: set platforms
Date: Sat, 30 May 2020 12:02:06 +0000
Message-ID: <89211.patch.905ac47d4c1f@nixpkgs.nixlore.dev>
In-Reply-To: <89211@nixpkgs.nixlore.dev>
References: <89211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89211/commits/905ac47d4c1fb016b637cd8cbdb3369d606316bd
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index b29d672d0e7e..5c5ec2c420a6 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -142,6 +142,7 @@ in
     homepage = "https://minecraft.net";
     maintainers = with maintainers; [ cpages ryantm infinisil ];
     license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
   };
 
   passthru.updateScript = ./update.sh;
