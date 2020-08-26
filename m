From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/ncgopher/default.nix
Date: Wed, 26 Aug 2020 13:15:39 +0000
Message-ID: <96372.patch.df3ddeee40d5@nixpkgs.nixlore.dev>
In-Reply-To: <96372@nixpkgs.nixlore.dev>
References: <96372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96372/commits/df3ddeee40d5215db64e105e830a27a27a3b08c0
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/applications/networking/ncgopher/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/ncgopher/default.nix b/pkgs/applications/networking/ncgopher/default.nix
index 12db1c066f94..2e5e840d50dc 100644
--- a/pkgs/applications/networking/ncgopher/default.nix
+++ b/pkgs/applications/networking/ncgopher/default.nix
@@ -19,11 +19,10 @@ rustPlatform.buildRustPackage rec {
   };
 
   cargoSha256 = "12r4vgrg2bkr3p61yxcsg02kppg84vn956l0v1vb08i94rxzc8zk";
-  verifyCargoDeps = true;
-  
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    (lib.getDev ncurses6)
+    ncurses6
     openssl
     sqlite
   ];
