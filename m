From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] hedgewars: don't build on hydra
Date: Tue, 09 Aug 2022 07:30:54 +0000
Message-ID: <185755.patch.f303875b7ed4@nixpkgs.nixlore.dev>
In-Reply-To: <185755@nixpkgs.nixlore.dev>
References: <185755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185755/commits/f303875b7ed45cf5389934ea499c6567528ffe14
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hedgewars/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/hedgewars/default.nix b/pkgs/games/hedgewars/default.nix
index 5173cdbd60b0..9d23b94f6c66 100644
--- a/pkgs/games/hedgewars/default.nix
+++ b/pkgs/games/hedgewars/default.nix
@@ -109,5 +109,6 @@ stdenv.mkDerivation rec {
     inherit (fpc.meta) platforms;
     # https://github.com/NixOS/nixpkgs/pull/185755#issuecomment-1219024584
     broken = true;
+    hydraPlatforms = platforms.none;
   };
 }
