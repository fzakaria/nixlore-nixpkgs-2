From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Update pkgs/servers/photoprism/backend.nix
Date: Sat, 30 Apr 2022 00:11:57 +0000
Message-ID: <170953.patch.8f7889ab3414@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/8f7889ab34140e38ca7f4daab52f70f89c3ab8fe
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/backend.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/photoprism/backend.nix b/pkgs/servers/photoprism/backend.nix
index 292e940c1754..2f12c47ebe57 100644
--- a/pkgs/servers/photoprism/backend.nix
+++ b/pkgs/servers/photoprism/backend.nix
@@ -26,7 +26,6 @@ buildGoModule rec {
   meta = with lib; {
     homepage = "https://photoprism.app";
     description = "Photoprism's backend";
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ misterio77 ];
   };
