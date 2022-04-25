From: "Snuggle" <^-^@snugg.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/pam: Make 'prompt' option wording more clear
Date: Mon, 25 Apr 2022 14:15:17 +0000
Message-ID: <170260.patch.1fa0cfbb4cb0@nixpkgs.nixlore.dev>
In-Reply-To: <170260@nixpkgs.nixlore.dev>
References: <170260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170260/commits/1fa0cfbb4cb0f06a7254fdd6462f7d1b5a65f81e
X-GitHub-Login: Snuggle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 8db63ddc1ddc..a6ff04619d5a 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -933,7 +933,7 @@ in
         default = null;
         type = with types; nullOr str;
         description = ''
-            Set individual prompt message for interactive mode. By setting this option, you can override the message shown by the <literal>cue</literal> option.
+            Set individual prompt message for interactive mode. By setting this option, you can set a message to be shown shown by the <literal>interactive</literal> option. Note: Requires <literal>interactive</literal> to be set to <literal>true</literal>.
         '';
       };
 
