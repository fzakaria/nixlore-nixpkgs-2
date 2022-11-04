From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] azure-agent.nix: rename networking.networkmanager to services.networkmanager
Date: Fri, 04 Nov 2022 09:57:52 +0000
Message-ID: <199494.patch.370b1a71281e@nixpkgs.nixlore.dev>
In-Reply-To: <199494@nixpkgs.nixlore.dev>
References: <199494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199494/commits/370b1a71281e948dfea2d1f54eff205f1f6567e4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index abe6455a1a69..b5ae809677a4 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -79,7 +79,7 @@ in
       assertion = pkgs.stdenv.hostPlatform.isx86;
       message = "Azure not currently supported on ${pkgs.stdenv.hostPlatform.system}";
     } {
-      assertion = config.networking.networkmanager.enable == false;
+      assertion = config.services.networkmanager.enable == false;
       message = "Windows Azure Linux Agent is not compatible with NetworkManager";
     } ];
 
