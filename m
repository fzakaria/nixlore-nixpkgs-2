From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.nginx-variants: also test nginxQuic
Date: Thu, 08 Jul 2021 21:45:09 +0000
Message-ID: <129693.patch.68a240b46a9c@nixpkgs.nixlore.dev>
In-Reply-To: <129693@nixpkgs.nixlore.dev>
References: <129693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129693/commits/68a240b46a9c839382ed797d2164c80571bc8442
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx-variants.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nginx-variants.nix b/nixos/tests/nginx-variants.nix
index a535030663bd..96a9a2c3b8c1 100644
--- a/nixos/tests/nginx-variants.nix
+++ b/nixos/tests/nginx-variants.nix
@@ -29,5 +29,5 @@ builtins.listToAttrs (
         };
       }
     )
-    [ "nginxStable" "nginxMainline" "nginxShibboleth" "openresty" "tengine" ]
+    [ "nginxStable" "nginxMainline" "nginxQuic" "nginxShibboleth" "openresty" "tengine" ]
 )
