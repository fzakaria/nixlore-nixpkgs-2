From: =?utf-8?q?Sol=C3=A8ne_Rapenne?= <solene.rapenne@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tmp: enable cleanOnBoot by default
Date: Wed, 14 Jun 2023 13:02:39 +0000
Message-ID: <237759.patch.9e0a8b2c2c02@nixpkgs.nixlore.dev>
In-Reply-To: <237759@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759/commits/9e0a8b2c2c02ffd63ba5aa4489a4d4172fb952db
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index fd16cd3fba42..bd0313fa61e3 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -16,7 +16,7 @@ in
     boot.tmp = {
       cleanOnBoot = mkOption {
         type = types.bool;
-        default = false;
+        default = true;
         description = lib.mdDoc ''
           Whether to delete all files in {file}`/tmp` during boot.
         '';
