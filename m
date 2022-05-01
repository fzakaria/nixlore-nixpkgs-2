From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] pkgs.tests.nixos-functions: remove deprecrated grub config
Date: Sun, 01 May 2022 15:25:48 +0000
Message-ID: <171149.patch.6daf5ab1bb38@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/6daf5ab1bb3837e4f8ec4b63ac580c1fcde9e349
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/nixos-functions/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
index f2914455246c..bd4afd34f44a 100644
--- a/pkgs/test/nixos-functions/default.nix
+++ b/pkgs/test/nixos-functions/default.nix
@@ -22,7 +22,6 @@ in lib.optionalAttrs stdenv.hostPlatform.isLinux (
 
     nixos-test = (pkgs.nixos {
       system.nixos = dummyVersioning;
-      boot.loader.grub.enable = false;
       fileSystems."/".device = "/dev/null";
     }).toplevel;
 
