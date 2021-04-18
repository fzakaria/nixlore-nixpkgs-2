From: =?utf-8?q?Humberto_Rond=C3=B3n?= <46423646+Antkibo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update default.nix
Date: Sun, 18 Apr 2021 21:08:57 +0000
Message-ID: <119829.patch.e19ab6f354af@nixpkgs.nixlore.dev>
In-Reply-To: <119829@nixpkgs.nixlore.dev>
References: <119829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119829/commits/e19ab6f354af06e0e3651b59b691e2f11b901c09
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/eternity-engine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
index 9ae1e157973e..5fd95bc8c4a1 100644
--- a/pkgs/games/eternity-engine/default.nix
+++ b/pkgs/games/eternity-engine/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
       --replace "/usr/local/share/eternity/base" "$out/share/eternity/base" \
       --replace "/usr/share/eternity/base" "$out/share/eternity/base"
   '';
-  
+
   meta = {
     homepage = "http://doomworld.com/eternity";
     description = "New school Doom port by James Haley";
