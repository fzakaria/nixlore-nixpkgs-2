From: "jamesbt365" <jamesbt365@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentabletdriver: remove hardcoded config path
Date: Thu, 05 Jan 2023 15:21:33 +0000
Message-ID: <209182.patch.ad491fec884b@nixpkgs.nixlore.dev>
In-Reply-To: <209182@nixpkgs.nixlore.dev>
References: <209182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209182/commits/ad491fec884b5d335890e0154d8bf464077e0b29
X-GitHub-Login: jamesbt365
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opentabletdriver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/opentabletdriver.nix b/nixos/modules/hardware/opentabletdriver.nix
index 6c5ca3d949e8..e3f418abce4f 100644
--- a/nixos/modules/hardware/opentabletdriver.nix
+++ b/nixos/modules/hardware/opentabletdriver.nix
@@ -61,7 +61,7 @@ in
 
       serviceConfig = {
         Type = "simple";
-        ExecStart = "${cfg.package}/bin/otd-daemon -c ${cfg.package}/lib/OpenTabletDriver/Configurations";
+        ExecStart = "${cfg.package}/bin/otd-daemon";
         Restart = "on-failure";
       };
     };
