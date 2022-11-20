From: "David Wilemski" <david@wilemski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall: remove stray quote from package option
Date: Sun, 20 Nov 2022 04:06:49 +0000
Message-ID: <202005.patch.c9543015d022@nixpkgs.nixlore.dev>
In-Reply-To: <202005@nixpkgs.nixlore.dev>
References: <202005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202005/commits/c9543015d02271ee41890f72d551a3872e8b4f8f
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This quote is not needed and shows up rendered in the manpage documenting this option.
---
 nixos/modules/services/networking/firewall.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 0242a3780ffc..27119dcc57c5 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -325,7 +325,7 @@ in
         example = literalExpression "pkgs.iptables-legacy";
         description =
           lib.mdDoc ''
-            The iptables package to use for running the firewall service."
+            The iptables package to use for running the firewall service.
           '';
       };
 
