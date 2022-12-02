From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] trailing whitespace
Date: Fri, 02 Dec 2022 22:42:20 +0000
Message-ID: <204191.patch.e16dc92fc565@nixpkgs.nixlore.dev>
In-Reply-To: <204191@nixpkgs.nixlore.dev>
References: <204191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204191/commits/e16dc92fc565dadb2fc43f02081d8b9d4537d4fa
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 3c8acfe2f42a..b9b64fdb9542 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -378,7 +378,7 @@ in
       listen_addr = mkDefault "${cfg.address}:${toString cfg.port}";
 
       private_key_path = mkDefault cfg.privateKeyFile;
-      
+
       noise = {
         private_key_path = mkDefault cfg.NoiseprivateKeyFile;
       };
@@ -403,7 +403,7 @@ in
         format = mkDefault cfg.logFormat;
         level = mkDefault cfg.logLevel;
       };
-      
+
       dns_config = {
         nameservers = mkDefault cfg.dns.nameservers;
         override_local_dns = mkDefault cfg.dns.overrideLocalDns;
