From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/security/vault.nix
Date: Mon, 04 Jul 2022 12:42:38 +0000
Message-ID: <180114.patch.55312629ecc0@nixpkgs.nixlore.dev>
In-Reply-To: <180114@nixpkgs.nixlore.dev>
References: <180114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180114/commits/55312629ecc0c4f02b286b624f3b271d57285aa2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/modules/services/security/vault.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index c03f9d9a57a5..4942a05fe73b 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -208,7 +208,7 @@ in
         ExecStart = "${cfg.package}/bin/vault server ${configOptions}";
         ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
         StateDirectory = "vault";
-        # In `dev` mode vault will put it's token here
+        # In `dev` mode vault will put its token here
         Environment = lib.optional (cfg.dev) "HOME=/var/lib/vault";
         PrivateDevices = true;
         PrivateTmp = true;
