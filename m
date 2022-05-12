From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/64] nixos/nginx: fix spelling and improve some wording
Date: Thu, 12 May 2022 06:18:23 +0000
Message-ID: <172663.patch.ff826593c48c@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/ff826593c48c6cb336ba2ec6bac8f8356bd7a3e1
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/nginx/vhost-options.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 2c77d6ee8162..0e1a7bfce46f 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -44,8 +44,8 @@ with lib;
         Note: this option overrides <literal>addSSL</literal>
         and <literal>onlySSL</literal>.
 
-        If you only want to set the addresses manually and not
-        the ports, take a look at <literal>listenAddresses</literal>
+        If you want to set the addresses manually but not
+        the ports, use <literal>listenAddresses</literal> instead.
       '';
     };
 
@@ -54,10 +54,10 @@ with lib;
 
       description = ''
         Listen addresses for this virtual host.
-        Compared to <literal>listen</literal> this only sets the addreses
-        and the ports are choosen automatically.
+        Unlike <literal>listen</literal>, this sets the addresses
+        but not the ports, which are chosen automatically.
 
-        Note: This option overrides <literal>enableIPv6</literal>
+        Note: This option overrides <literal>enableIPv6</literal>.
       '';
       default = [];
       example = [ "127.0.0.1" "::1" ];
