From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/games/bastet/default.nix
Date: Wed, 03 Nov 2021 08:10:37 +0000
Message-ID: <144380.patch.bd7499ed6171@nixpkgs.nixlore.dev>
In-Reply-To: <144380@nixpkgs.nixlore.dev>
References: <144380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144380/commits/bd7499ed61717a3936283311147803c07bd06c85
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/bastet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/bastet/default.nix b/pkgs/games/bastet/default.nix
index 74d83424f76b..0b9f41507303 100644
--- a/pkgs/games/bastet/default.nix
+++ b/pkgs/games/bastet/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     # Fix pending upstream inclusion for ncurses-6.3:
     #  https://github.com/fph/bastet/pull/21
     (fetchpatch {
-      name = "ncurses-6.3";
+      name = "ncurses-6.3.patch";
       url = "https://github.com/fph/bastet/commit/54a6d127351ea2c62f50efafe97c5b02e23e86a7.patch";
       sha256 = "14v95b0m16m6ycd82i3wpp81kbmj6qz029b1m5483dkk6mwz98iy";
     })
