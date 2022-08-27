From: "xeals" <dev@xeal.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/portunus: fix typo in option usage
Date: Sat, 27 Aug 2022 07:53:36 +0000
Message-ID: <188464.patch.5a9b7f45146f@nixpkgs.nixlore.dev>
In-Reply-To: <188464@nixpkgs.nixlore.dev>
References: <188464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188464/commits/5a9b7f45146fce474fce41536502c59c2fe3e1a1
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/portunus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
index a2247272fa26..afe145d7cc63 100644
--- a/nixos/modules/services/misc/portunus.nix
+++ b/nixos/modules/services/misc/portunus.nix
@@ -212,7 +212,7 @@ in
 
         staticClients = forEach cfg.dex.oidcClients (client: {
           inherit (client) id;
-          redirectURIs = [ client.callbackURI ];
+          redirectURIs = [ client.callbackURL ];
           name = "OIDC for ${client.id}";
           secret = "$DEX_CLIENT_${client.id}";
         });
