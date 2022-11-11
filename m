From: "Jonathan Lorimer" <32466011+JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update nixos/modules/services/databases/postgresql.nix
Date: Fri, 11 Nov 2022 16:43:31 +0000
Message-ID: <200724.patch.4e502a1c4d20@nixpkgs.nixlore.dev>
In-Reply-To: <200724@nixpkgs.nixlore.dev>
References: <200724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200724/commits/4e502a1c4d207610b0964b92bb41e574ed62e9c9
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 910c149b8f59..154967840533 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -186,7 +186,7 @@ in
               '';
               default = {};
               defaultText = lib.literalMD ''
-                If not set then the user created will have the default permissions assigned by postgres
+                The default, `null`, means that the user created will have the default permissions assigned by PostgreSQL. Subsequent server starts will not set or unset the clause, so imperative changes are preserved.
               '';
               type = types.submodule {
                 options = let
