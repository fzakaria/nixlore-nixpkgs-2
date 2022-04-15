From: "alyokhin" <ipochto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] removed trailing whitespace
Date: Fri, 15 Apr 2022 15:51:32 +0000
Message-ID: <168796.patch.5069e8b4297c@nixpkgs.nixlore.dev>
In-Reply-To: <168796@nixpkgs.nixlore.dev>
References: <168796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168796/commits/5069e8b4297ceea39003ce4500bd9971702e17f9
X-GitHub-Login: ipochto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 5132ab2ac62b..58e583d19db6 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -151,7 +151,7 @@ let
                       "metric ${toString cfg.defaultGateway6.metric}"
                     } proto static
                   ''}
-                  ${optionalString (cfg.defaultGateway6.srcAddress != null) 
+                  ${optionalString (cfg.defaultGateway6.srcAddress != null)
                     "sleep 2s && "}ip -6 route replace default ${optionalString (cfg.defaultGateway6.metric != null)
                       "metric ${toString cfg.defaultGateway6.metric}"
                     } via "${cfg.defaultGateway6.address}" ${
