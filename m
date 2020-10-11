From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tools: add firefox to systemPackages example
Date: Sun, 11 Oct 2020 03:15:05 +0000
Message-ID: <100199.patch.2d6a69484242@nixpkgs.nixlore.dev>
In-Reply-To: <100199@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199/commits/2d6a694842423d147ea9beb5612359748c76e35c
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in the graphical iso's.
---
 nixos/modules/installer/tools/tools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 999306137ee0..5c6e79be5d6b 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -132,6 +132,7 @@ in
         # \$ nix search wget
         # environment.systemPackages = with pkgs; [
         #   wget vim
+        #   firefox
         # ];
 
         # Some programs need SUID wrappers, can be configured further or are
