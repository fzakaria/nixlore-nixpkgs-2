From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mailman: remove obsolete setting
Date: Tue, 05 Apr 2022 10:23:23 +0000
Message-ID: <167323.patch.e7c301df52ed@nixpkgs.nixlore.dev>
In-Reply-To: <167323@nixpkgs.nixlore.dev>
References: <167323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167323/commits/e7c301df52edcf6043ebd56b0da8db94be621d96
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was dropped in mailman 3.2.0.
---
 nixos/modules/services/mail/mailman.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 0c9b38b44b24..b01760ec4d13 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -192,7 +192,6 @@ in {
         log_dir = "/var/log/mailman";
         lock_dir = "$var_dir/lock";
         etc_dir = "/etc";
-        ext_dir = "$etc_dir/mailman.d";
         pid_file = "/run/mailman/master.pid";
       };
 
