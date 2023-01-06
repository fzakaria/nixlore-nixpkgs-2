From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/maintainers/scripts/lxd/lxd-image.nix: get rid of `with lib;`
Date: Fri, 06 Jan 2023 15:34:03 +0000
Message-ID: <209325.patch.af675204d01b@nixpkgs.nixlore.dev>
In-Reply-To: <209325@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325/commits/af675204d01b05251f6f889e3c7898ab7f0e22fa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/lxd/lxd-image.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/maintainers/scripts/lxd/lxd-image.nix b/nixos/maintainers/scripts/lxd/lxd-image.nix
index cf30836dffe5..07605c5c3120 100644
--- a/nixos/maintainers/scripts/lxd/lxd-image.nix
+++ b/nixos/maintainers/scripts/lxd/lxd-image.nix
@@ -1,7 +1,5 @@
 { lib, config, pkgs, ... }:
 
-with lib;
-
 {
   imports = [
     ../../../modules/virtualisation/lxc-container.nix
