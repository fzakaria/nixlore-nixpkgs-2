From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fixup: fix the build output name
Date: Tue, 20 Oct 2020 04:33:17 +0000
Message-ID: <101120.patch.a776c909c727@nixpkgs.nixlore.dev>
In-Reply-To: <101120@nixpkgs.nixlore.dev>
References: <101120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101120/commits/a776c909c7276597d112c5752e9e64cef907e9bf
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vagrant-virtualbox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
index d2696f47e9d1..b193b393ccd9 100644
--- a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
+++ b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
@@ -12,7 +12,7 @@
 
   # generate the box v1 format which is much easier to generate
   # https://www.vagrantup.com/docs/boxes/format.html
-  system.build.virtualboxVagrant = pkgs.runCommand
+  system.build.vagrantVirtualbox = pkgs.runCommand
     "virtualbox-vagrant.box"
     {}
     ''
