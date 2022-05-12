From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/64] treewide: fix misspellings of "configurations"
Date: Thu, 12 May 2022 06:17:48 +0000
Message-ID: <172663.patch.c77b94a1df65@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/c77b94a1df6509d670b2c9fbc9756268e2919b68
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/stunnel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index df4908a0fff9..69e6ab06f99e 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -130,7 +130,7 @@ in
 
 
       servers = mkOption {
-        description = "Define the server configuations.";
+        description = "Define the server configurations.";
         type = with types; attrsOf (submodule serverConfig);
         example = {
           fancyWebserver = {
