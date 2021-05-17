From: "Michael Francis" <edude03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update openvswitch.nix
Date: Mon, 17 May 2021 13:01:26 +0000
Message-ID: <123364.patch.80830373f08c@nixpkgs.nixlore.dev>
In-Reply-To: <123364@nixpkgs.nixlore.dev>
References: <123364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123364/commits/80830373f08c7affe08b2806bee2f7fc5d85e9fc
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/openvswitch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index a351974b4814..ccf32641df62 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -145,7 +145,7 @@ in {
   }
   (mkIf (cfg.ipsec && (versionOlder cfg.package.version "2.6.0")) {
     environment.systemPackages = [ pkgs.ipsecTools ];
-  
+
     services.racoon.enable = true;
     services.racoon.configPath = "${runDir}/ipsec/etc/racoon/racoon.conf";
 
