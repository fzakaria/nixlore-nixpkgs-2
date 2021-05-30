From: "Izzy Lancaster" <avrisaac555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] amazon-config: virtualization -> virtualisation
Date: Sun, 30 May 2021 01:55:03 +0000
Message-ID: <124925.patch.9cd6c6a8d0be@nixpkgs.nixlore.dev>
In-Reply-To: <124925@nixpkgs.nixlore.dev>
References: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925/commits/9cd6c6a8d0be16c4bdfd9769391106e52acdc91d
X-GitHub-Login: xenia-foxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/amazon-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/amazon-config.nix b/nixos/modules/virtualisation/amazon-config.nix
index 7e20f6c9de74..a5ae505b0c21 100644
--- a/nixos/modules/virtualisation/amazon-config.nix
+++ b/nixos/modules/virtualisation/amazon-config.nix
@@ -23,7 +23,7 @@ in
     ];
 
     ec2.metadata.enable = true;
-    virtualization.amazon-init.enable = true;
+    virtualisation.amazon-init.enable = true;
 
     profiles.headless.enable = true;
     profiles.headless.serial.enable = true;
