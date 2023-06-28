From: "iliana etaoin" <iliana@buttslol.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] keycloak.plugins.keycloak-discord: correct license metadata
Date: Wed, 28 Jun 2023 03:44:35 +0000
Message-ID: <240257.patch.6e70ee63ea7a@nixpkgs.nixlore.dev>
In-Reply-To: <240257@nixpkgs.nixlore.dev>
References: <240257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240257/commits/6e70ee63ea7a200f6915c1018a56465fc5f51541
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wadahiro/keycloak-discord/blob/v0.3.1/ejb/src/main/java/org/keycloak/social/discord/DiscordIdentityProvider.java
---
 pkgs/servers/keycloak/keycloak-discord/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/keycloak/keycloak-discord/default.nix b/pkgs/servers/keycloak/keycloak-discord/default.nix
index 047bc67fbc56..0605145ff96f 100644
--- a/pkgs/servers/keycloak/keycloak-discord/default.nix
+++ b/pkgs/servers/keycloak/keycloak-discord/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/wadahiro/keycloak-discord";
     description = "Keycloak Social Login extension for Discord";
-    license = licenses.apsl20;
+    license = licenses.asl20;
     maintainers = with maintainers; [ mkg20001 ];
   };
 }
