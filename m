From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] azure: Remove outdated files
Date: Sun, 04 Jun 2023 08:48:20 +0000
Message-ID: <235902.patch.8d826d449bfe@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/8d826d449bfef58c75774d9041e03f09f10913dd
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-bootstrap-blobs.nix | 3 ---
 nixos/modules/virtualisation/azure-images.nix          | 5 -----
 2 files changed, 8 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/azure-bootstrap-blobs.nix
 delete mode 100644 nixos/modules/virtualisation/azure-images.nix

diff --git a/nixos/modules/virtualisation/azure-bootstrap-blobs.nix b/nixos/modules/virtualisation/azure-bootstrap-blobs.nix
deleted file mode 100644
index 281be9a12318..000000000000
--- a/nixos/modules/virtualisation/azure-bootstrap-blobs.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{
-    "16.03" = "https://nixos.blob.core.windows.net/images/nixos-image-16.03.847.8688c17-x86_64-linux.vhd";
-}
diff --git a/nixos/modules/virtualisation/azure-images.nix b/nixos/modules/virtualisation/azure-images.nix
deleted file mode 100644
index 22c82fc14f65..000000000000
--- a/nixos/modules/virtualisation/azure-images.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-let self = {
-  "16.09" = "https://nixos.blob.core.windows.net/images/nixos-image-16.09.1694.019dcc3-x86_64-linux.vhd";
-
-  latest = self."16.09";
-}; in self
