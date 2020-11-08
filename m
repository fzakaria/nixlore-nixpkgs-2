From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/misc/macdylibbundler/default.nix
Date: Sun, 08 Nov 2020 20:31:20 +0000
Message-ID: <103163.patch.7c496a5fb4c8@nixpkgs.nixlore.dev>
In-Reply-To: <103163@nixpkgs.nixlore.dev>
References: <103163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103163/commits/7c496a5fb4c884c46ecc69355665c9af3ef260a2
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/misc/macdylibbundler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/macdylibbundler/default.nix b/pkgs/development/tools/misc/macdylibbundler/default.nix
index a032bc5644dc..5008175363cb 100644
--- a/pkgs/development/tools/misc/macdylibbundler/default.nix
+++ b/pkgs/development/tools/misc/macdylibbundler/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
 
   postInstall = ''
     wrapProgram $out/bin/dylibbundler \
-      --prefix PATH : "${cctools}/bin"
+      --prefix PATH ":" "${cctools}/bin"
   '';
 
   meta = with stdenv.lib; {
