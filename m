From: =?utf-8?q?Andr=C3=A9_Schr=C3=B6der?= <andre.schroeder@andresco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: Fix Markdown syntax of link
Date: Mon, 17 Jul 2023 21:46:30 +0000
Message-ID: <244061.patch.9858973daddb@nixpkgs.nixlore.dev>
In-Reply-To: <244061@nixpkgs.nixlore.dev>
References: <244061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244061/commits/9858973daddbccb53a926265a5458e7e81791f8f
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The typo was introduced in 1d41cff3dc4c8f37bb5841f51fcbff705e169178
---
 nixos/modules/services/security/vaultwarden/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 98ab8595bddf..d22e6b5b40cd 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -121,7 +121,7 @@ in {
         The available configuration options can be found in
         [the environment template file](https://github.com/dani-garcia/vaultwarden/blob/${vaultwarden.version}/.env.template).
 
-        See ()[#opt-services.vaultwarden.environmentFile) for how
+        See [](#opt-services.vaultwarden.environmentFile) for how
         to set up access to the Admin UI to invite initial users.
       '';
     };
