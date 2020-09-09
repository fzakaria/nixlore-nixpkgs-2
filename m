From: "Mathnerd314" <mathnerd314.gph+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unnethack: Add patch comment
Date: Wed, 09 Sep 2020 20:33:01 +0000
Message-ID: <97595.patch.fe4b357d496c@nixpkgs.nixlore.dev>
In-Reply-To: <97595@nixpkgs.nixlore.dev>
References: <97595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97595/commits/fe4b357d496c4fcbe24d593229e3d812a3acbaa4
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/games/unnethack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/unnethack/default.nix b/pkgs/games/unnethack/default.nix
index 724bc8bfe515..2dde86297e87 100644
--- a/pkgs/games/unnethack/default.nix
+++ b/pkgs/games/unnethack/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "GAMEPERM=744" ];
   patches = [
+    # fix regression with bison, merged in master
     (fetchpatch {
       name = "fix-bison.patch";
       url = "https://github.com/UnNetHack/UnNetHack/commit/04f0a3a850a94eb8837ddcef31303968240d1c31.patch";
