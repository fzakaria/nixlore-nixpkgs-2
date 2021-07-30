From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] Added description to nordvpn package option
Date: Fri, 30 Jul 2021 15:25:53 +0000
Message-ID: <132082.patch.582634dad939@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/582634dad939df282398b65b03401c00bde976ba
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 11491170ba22..765b8612772d 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -10,6 +10,7 @@ in {
       enable = mkEnableOption "nordvpn";
 
       package = mkOption {
+        description = "NordVPN Package";
         type = types.package;
         default = pkgs.nordvpn;
       };
