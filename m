From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix typo
Date: Thu, 16 Sep 2021 23:41:36 +0000
Message-ID: <138205.patch.e6906e7b14c5@nixpkgs.nixlore.dev>
In-Reply-To: <138205@nixpkgs.nixlore.dev>
References: <138205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138205/commits/e6906e7b14c5eccfc57d652e309c604d010b050c
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postfix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 1f3d16a858f3..6d2fde57a34e 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -312,7 +312,7 @@ in
       };
 
       submissionsOptions = mkOption {
-        type = with types; attrOf str;
+        type = with types; attrsOf str;
         default = {
           smtpd_sasl_auth_enable = "yes";
           smtpd_client_restrictions = "permit_sasl_authenticated,reject";
