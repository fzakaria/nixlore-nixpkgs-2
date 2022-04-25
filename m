From: "Snuggle" <^-^@snugg.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/pam: Resolve trailing whitespace on empty line
Date: Mon, 25 Apr 2022 14:15:18 +0000
Message-ID: <170260.patch.ca58a9ee4c47@nixpkgs.nixlore.dev>
In-Reply-To: <170260@nixpkgs.nixlore.dev>
References: <170260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170260/commits/ca58a9ee4c474b2d2a2b386adb6be566448749f7
X-GitHub-Login: Snuggle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a6ff04619d5a..11c79d691997 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -928,7 +928,7 @@ in
           Recommended if your device doesn’t have a tactile trigger.
         '';
       };
-      
+
       prompt = mkOption {
         default = null;
         type = with types; nullOr str;
