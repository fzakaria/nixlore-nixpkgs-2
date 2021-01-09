From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/gitea: remove redundant description
Date: Sat, 09 Jan 2021 11:34:13 +0000
Message-ID: <108848.patch.c3ae6dd0f122@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848/commits/c3ae6dd0f1225ff0a0ddf907bf826663adc42e01
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index e3783a45eacd..f474cd75d949 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -49,7 +49,7 @@ in
 
       cache = {
         redis = {
-          enable = mkEnableOption "Enable the redis cache";
+          enable = mkEnableOption "Redis cache";
           network = mkOption {
             description = "Socket type";
             type = types.enum [ "tcp" "unix" ];
@@ -94,7 +94,7 @@ in
           };
         };
         memcached = {
-          enable = mkEnableOption "Enable memcached cache";
+          enable = mkEnableOption "memcached cache";
           caches = mkOption {
             description = "Memcached caches";
             type = types.listOf (types.submodule (
@@ -118,7 +118,7 @@ in
           };
         };
         memory = {
-          enable = mkEnableOption "Enable the built-in memory cache";
+          enable = mkEnableOption "memory cache";
         };
       };
 
