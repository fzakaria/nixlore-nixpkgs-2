From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] nixos/tests/iscsi-multipath-root: remove deprecrated grub config
Date: Sun, 01 May 2022 15:25:44 +0000
Message-ID: <171149.patch.a926e3851ee0@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/a926e3851ee0ac2a92d833c84d900a568b5abfeb
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/iscsi-multipath-root.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/iscsi-multipath-root.nix b/nixos/tests/iscsi-multipath-root.nix
index 92ae9990c947..0c009f06f13c 100644
--- a/nixos/tests/iscsi-multipath-root.nix
+++ b/nixos/tests/iscsi-multipath-root.nix
@@ -120,7 +120,6 @@ import ./make-test-python.nix (
 
       initiatorRootDisk = { config, pkgs, modulesPath, lib, ... }: {
         boot.initrd.network.enable = true;
-        boot.loader.grub.enable = false;
 
         boot.kernelParams = lib.mkOverride 5 (
           [
