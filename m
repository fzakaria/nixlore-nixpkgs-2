From: "April John" <30842467+CutestNekoAqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/games/minosoft/default.nix
Date: Thu, 20 Jul 2023 20:26:20 +0000
Message-ID: <244566.patch.985f2b1b64ad@nixpkgs.nixlore.dev>
In-Reply-To: <244566@nixpkgs.nixlore.dev>
References: <244566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244566/commits/985f2b1b64adef1eb46126cea20e3efeca80dc5c
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/games/minosoft/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minosoft/default.nix b/pkgs/games/minosoft/default.nix
index 53431a7402fe..877795198325 100644
--- a/pkgs/games/minosoft/default.nix
+++ b/pkgs/games/minosoft/default.nix
@@ -85,7 +85,7 @@ in stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.bixilon.de/bixilon/minosoft";
     description = "An open source Minecraft re-implementation written from scratch";
     sourceProvenance = with sourceTypes; [
