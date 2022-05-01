From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] nixos/tests/iscsi-root: remove deprecrated grub config
Date: Sun, 01 May 2022 15:25:45 +0000
Message-ID: <171149.patch.9794d469bd29@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/9794d469bd29ccf8e0392af8c1a8938f1305499d
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/iscsi-root.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/iscsi-root.nix b/nixos/tests/iscsi-root.nix
index eb0719edc379..e042407d150a 100644
--- a/nixos/tests/iscsi-root.nix
+++ b/nixos/tests/iscsi-root.nix
@@ -103,7 +103,6 @@ import ./make-test-python.nix (
           };
 
           initiatorRootDisk = { config, pkgs, modulesPath, lib, ... }: {
-            boot.loader.grub.enable = false;
             boot.kernelParams = lib.mkOverride 5 (
               [
                 "boot.shell_on_fail"
