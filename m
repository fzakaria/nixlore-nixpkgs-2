From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/maintainers/scripts/lxd/lxd-image-inner.nix: get rid of `with lib;`
Date: Fri, 06 Jan 2023 15:34:02 +0000
Message-ID: <209325.patch.2f6eec7c6e5b@nixpkgs.nixlore.dev>
In-Reply-To: <209325@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325/commits/2f6eec7c6e5ba737c823b427323260bc1601242c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/lxd/lxd-image-inner.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/maintainers/scripts/lxd/lxd-image-inner.nix b/nixos/maintainers/scripts/lxd/lxd-image-inner.nix
index c8cf2a04fb10..c54a49f2f18b 100644
--- a/nixos/maintainers/scripts/lxd/lxd-image-inner.nix
+++ b/nixos/maintainers/scripts/lxd/lxd-image-inner.nix
@@ -4,8 +4,6 @@
 
 { config, pkgs, lib, ... }:
 
-with lib;
-
 {
   imports =
     [ # Include the default lxd configuration.
