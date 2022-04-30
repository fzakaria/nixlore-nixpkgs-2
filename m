From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] Update pkgs/servers/photoprism/backend.nix
Date: Sat, 30 Apr 2022 00:11:56 +0000
Message-ID: <170953.patch.32f08f886351@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/32f08f88635104bc440d7f39a2b17cb6fe017b5f
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/backend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/photoprism/backend.nix b/pkgs/servers/photoprism/backend.nix
index 45fe05ec4af7..292e940c1754 100644
--- a/pkgs/servers/photoprism/backend.nix
+++ b/pkgs/servers/photoprism/backend.nix
@@ -27,7 +27,7 @@ buildGoModule rec {
     homepage = "https://photoprism.app";
     description = "Photoprism's backend";
     platforms = [ "x86_64-linux" "aarch64-linux" ];
-    license = licenses.agpl3;
+    license = licenses.agpl3Only;
     maintainers = with maintainers; [ misterio77 ];
   };
 }
