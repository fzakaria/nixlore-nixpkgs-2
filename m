From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] Update pkgs/servers/photoprism/default.nix
Date: Sat, 30 Apr 2022 00:11:52 +0000
Message-ID: <170953.patch.27f447cc335b@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/27f447cc335bfa24f69053aa69156fbf793957ba
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
index c6951a541d17..cd7c3b4254b8 100644
--- a/pkgs/servers/photoprism/default.nix
+++ b/pkgs/servers/photoprism/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
 
     mkdir -p $out/{bin,assets}
     # install backend
-    cp ${backend}/bin/photoprism $out/bin/photoprism
+    ln -s ${backend}/bin/photoprism $out/bin/photoprism
     # install frontend
     cp -r ${frontend}/assets $out/
     # install tensorflow models
