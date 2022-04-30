From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] Update pkgs/servers/photoprism/frontend.nix
Date: Sat, 30 Apr 2022 00:11:58 +0000
Message-ID: <170953.patch.b736772719d9@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/b736772719d9dd52747fd7c53f6b451ae516b05e
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/frontend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
index a0ea690396a6..7ee266223ce3 100644
--- a/pkgs/servers/photoprism/frontend.nix
+++ b/pkgs/servers/photoprism/frontend.nix
@@ -13,7 +13,7 @@ let
 in
 stdenv.mkDerivation {
   inherit src version;
-  name = "photoprism-frontend";
+  pname = "photoprism-frontend";
 
   buildInputs = [ nodejs-14_x ];
 
