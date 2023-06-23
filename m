From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/60] nixos/keter: Run nixpkgs-fmt
Date: Fri, 23 Jun 2023 03:15:54 +0000
Message-ID: <239281.patch.5db9c2e666a1@nixpkgs.nixlore.dev>
In-Reply-To: <239281@nixpkgs.nixlore.dev>
References: <239281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239281/commits/5db9c2e666a1bf3e3480eca02fc839edae766c4c
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/keter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
index 1da0ceec1f3e..bce2e8372b78 100644
--- a/nixos/modules/services/web-servers/keter/default.nix
+++ b/nixos/modules/services/web-servers/keter/default.nix
@@ -1,7 +1,7 @@
 { config, pkgs, lib, ... }:
 let
   cfg = config.services.keter;
-  yaml = pkgs.formats.yaml {};
+  yaml = pkgs.formats.yaml { };
 in
 {
   meta = {
@@ -52,7 +52,7 @@ Keep an old app running and swap the ports when the new one is booted.
                 };
                 port = lib.mkOption {
                   type = lib.types.int;
-                  description =  lib.mdDoc "port";
+                  description = lib.mdDoc "port";
                 };
               };
             });
