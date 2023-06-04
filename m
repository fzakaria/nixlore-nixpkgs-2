From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] azure: Remove azure-config.nix
Date: Sun, 04 Jun 2023 08:48:22 +0000
Message-ID: <235902.patch.e90a67ffc98a@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/e90a67ffc98a9e246c8df5001c10e5ffd5886929
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-config.nix | 5 -----
 1 file changed, 5 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/azure-config.nix

diff --git a/nixos/modules/virtualisation/azure-config.nix b/nixos/modules/virtualisation/azure-config.nix
deleted file mode 100644
index 780bd1b78dce..000000000000
--- a/nixos/modules/virtualisation/azure-config.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ modulesPath, ... }:
-
-{
-  imports = [ "${modulesPath}/virtualisation/azure-image.nix" ];
-}
