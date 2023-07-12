From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/krb5: add h7x4 as maintainer
Date: Wed, 12 Jul 2023 23:44:45 +0000
Message-ID: <243169.patch.5ee94c017070@nixpkgs.nixlore.dev>
In-Reply-To: <243169@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169/commits/5ee94c017070bf8fb6e074a34076db8a4cd51d7c
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/krb5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
index 0a406972e3dc..5921982f954c 100644
--- a/nixos/modules/security/krb5/default.nix
+++ b/nixos/modules/security/krb5/default.nix
@@ -85,6 +85,6 @@ in {
   };
 
   meta.maintainers = builtins.attrValues {
-    inherit (lib.maintainers) dblsaiko;
+    inherit (lib.maintainers) dblsaiko h7x4;
   };
 }
