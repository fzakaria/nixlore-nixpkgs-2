From: "Mika Feiler" <m@mikf.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cataclysmDDA: update mods: mirror github user
Date: Sun, 19 Sep 2021 16:47:16 +0000
Message-ID: <138549.patch.7e4599a10b96@nixpkgs.nixlore.dev>
In-Reply-To: <138549@nixpkgs.nixlore.dev>
References: <138549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138549/commits/7e4599a10b96e384b65fc9ace1b0d438acfa91a4
X-GitHub-Login: mkf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SomeDeadGuy/UndeadPeopleTileset disappeared from GitHub, replaced with jmz-b/UndeadPeopleTileset who mirrored it
---
 .../cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix b/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
index 7a58cea82081..07465d137c3e 100644
--- a/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
+++ b/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
@@ -5,7 +5,7 @@ buildTileSet {
   version = "2020-07-08";
 
   src = fetchFromGitHub {
-    owner = "SomeDeadGuy";
+    owner = "jmz-b";
     repo = "UndeadPeopleTileset";
     rev = "f7f13b850fafe2261deee051f45d9c611a661534";
     sha256 = "0r06srjr7rq51jk9yfyxz80nfgb98mkn86cbcjfxpibgbqvcp0zm";
@@ -15,7 +15,7 @@ buildTileSet {
 
   meta = with lib; {
     description = "Cataclysm DDA tileset based on MSX++ tileset";
-    homepage = "https://github.com/SomeDeadGuy/UndeadPeopleTileset";
+    homepage = "https://github.com/jmz-b/UndeadPeopleTileset";
     license = licenses.unfree;
     maintainers = with maintainers; [ mnacamura ];
     platforms = platforms.all;
