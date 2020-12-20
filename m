From: "Victor Nawothnig" <dminuoso+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add example
Date: Sun, 20 Dec 2020 23:50:33 +0000
Message-ID: <107296.patch.6f310e5e369f@nixpkgs.nixlore.dev>
In-Reply-To: <107296@nixpkgs.nixlore.dev>
References: <107296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107296/commits/6f310e5e369ffdb1e0ee66cba63f43413032fbd6
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unifi.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index 9a4c71a4da38..cf5802b1019e 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -33,6 +33,9 @@ let
             description = ''
                 The gateway configuration as per https://help.ui.com/hc/en-us/articles/215458888-UniFi-USG-Advanced-Configuration-Using-config-gateway-json as nix path to a JSON file.
             '';
+            example = ''
+               { config.services.unifi.sites.default.configGatewayFile = ./config.gateway.json; }
+            '';
         };
     };
   };
