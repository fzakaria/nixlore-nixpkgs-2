From: =?utf-8?q?Hauke_L=C3=B6ffler?= <hloeffler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/text/rgxg/default.nix
Date: Thu, 01 Oct 2020 16:45:51 +0000
Message-ID: <99302.patch.80f5cb20d1e4@nixpkgs.nixlore.dev>
In-Reply-To: <99302@nixpkgs.nixlore.dev>
References: <99302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99302/commits/80f5cb20d1e4317407aa8ad5b334e72351cda162
X-GitHub-Login: hloeffler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/tools/text/rgxg/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
index 94bba3cbb350..b480e71b34b4 100644
--- a/pkgs/tools/text/rgxg/default.nix
+++ b/pkgs/tools/text/rgxg/default.nix
@@ -19,8 +19,7 @@ stdenv.mkDerivation rec {
  '';
 
   meta = with stdenv.lib; {
-    description = ''rgxg (ReGular eXpression Generator) is a C library and a command-line tool
-    to generate (extended) regular expressions.'';
+    description = "A C library and a command-line tool to generate (extended) regular expressions";
     license = licenses.zlib;
     maintainers = with maintainers; [ hloeffler ];
     homepage = "https://rgxg.github.io/";
