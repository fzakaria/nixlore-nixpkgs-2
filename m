From: "Morgan Helton" <morgan@imubit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kasmweb: add networkSubnet to init script substitutions
Date: Fri, 06 Oct 2023 20:36:33 +0000
Message-ID: <259456.patch.ee142179269c@nixpkgs.nixlore.dev>
In-Reply-To: <259456@nixpkgs.nixlore.dev>
References: <259456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259456/commits/ee142179269c90ba1c26bafc22a304202fbb35eb
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kasmweb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/kasmweb/default.nix b/nixos/modules/services/web-apps/kasmweb/default.nix
index 0d78025ecf0f..2ae011a64f05 100644
--- a/nixos/modules/services/web-apps/kasmweb/default.nix
+++ b/nixos/modules/services/web-apps/kasmweb/default.nix
@@ -153,6 +153,7 @@ in
             postgresPassword = cfg.postgres.password;
             inherit (cfg)
               datastorePath
+              networkSubnet
               sslCertificate
               sslCertificateKey
               redisPassword
