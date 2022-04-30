From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] Update pkgs/servers/photoprism/frontend.nix
Date: Sat, 30 Apr 2022 00:11:55 +0000
Message-ID: <170953.patch.1fb53d0931d4@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/1fb53d0931d46efce2f502a7c22fd8a2d3aad1fb
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/frontend.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
index 83dc1380e111..a0ea690396a6 100644
--- a/pkgs/servers/photoprism/frontend.nix
+++ b/pkgs/servers/photoprism/frontend.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation {
   meta = with lib; {
     homepage = "https://photoprism.app";
     description = "Photoprism's frontend";
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
     license = licenses.agpl3;
     maintainers = with maintainers; [ misterio77 ];
   };
