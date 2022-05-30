From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] keeperrl: mark broken
Date: Mon, 30 May 2022 20:41:13 +0000
Message-ID: <175520.patch.0eaab8740480@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/0eaab8740480dde7b7cb090760a6a2884a495d0d
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/keeperrl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
index bd49b821f9e1..91284fafb34c 100644
--- a/pkgs/games/keeperrl/default.nix
+++ b/pkgs/games/keeperrl/default.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    broken = true;
     description = "A dungeon management rogue-like";
     homepage = "https://keeperrl.com/";
     license = licenses.gpl2;
