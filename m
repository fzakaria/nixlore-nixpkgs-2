From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdlpop: Add changelog
Date: Sat, 18 Feb 2023 22:32:17 +0000
Message-ID: <217019.patch.3c46639d257e@nixpkgs.nixlore.dev>
In-Reply-To: <217019@nixpkgs.nixlore.dev>
References: <217019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217019/commits/3c46639d257efdda8a5f13e2b1257e94be2a60f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sdlpop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/sdlpop/default.nix b/pkgs/games/sdlpop/default.nix
index ee756a304bd9..52e1604acc43 100644
--- a/pkgs/games/sdlpop/default.nix
+++ b/pkgs/games/sdlpop/default.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Open-source port of Prince of Persia";
     homepage = "https://github.com/NagyD/SDLPoP";
+    changelog = "https://github.com/NagyD/SDLPoP/blob/v${version}/doc/ChangeLog.txt";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ iblech ];
     platforms = platforms.unix;
