From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tools: add firefox to systemPackages example
Date: Sat, 24 Oct 2020 15:37:23 +0000
Message-ID: <101565.patch.3e594ad891bf@nixpkgs.nixlore.dev>
In-Reply-To: <101565@nixpkgs.nixlore.dev>
References: <101565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101565/commits/3e594ad891bf99e9a05e3b19ebdba2264f8569a8
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in the graphical iso's.

(cherry picked from commit 2d6a694842423d147ea9beb5612359748c76e35c)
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
