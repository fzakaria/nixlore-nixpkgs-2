From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] emptty: remove vestigal package namespace
Date: Sun, 02 Apr 2023 15:56:58 +0000
Message-ID: <224378.patch.938d4c7a099d@nixpkgs.nixlore.dev>
In-Reply-To: <224378@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378/commits/938d4c7a099d4fcd86131d6bc55eb8e25cf55b00
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/emptty.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
index be10a9982868..104274b68e30 100644
--- a/nixos/modules/services/display-managers/emptty.nix
+++ b/nixos/modules/services/display-managers/emptty.nix
@@ -86,7 +86,7 @@ in
 
       package = mkOption {
         type = types.package;
-        default = pkgs.myPackages.emptty;
+        default = pkgs.emptty;
         description = lib.mdDoc "Derivation to use for emptty.";
       };
 
