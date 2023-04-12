From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/keter: Run nixpkgs-fmt
Date: Wed, 12 Apr 2023 10:25:36 +0000
Message-ID: <225877.patch.5c4ae23ec0e2@nixpkgs.nixlore.dev>
In-Reply-To: <225877@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877/commits/5c4ae23ec0e2b613eeb93b93092b486e755bc975
X-GitHub-Login: jappeace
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
