From: "Ruby Iris Juric" <ruby@srxl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: fix typo in listenAdresses
Date: Sun, 15 Aug 2021 10:53:42 +0000
Message-ID: <134161.patch.035dcc0e7ea6@nixpkgs.nixlore.dev>
In-Reply-To: <134161@nixpkgs.nixlore.dev>
References: <134161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134161/commits/035dcc0e7ea6a59990fe9bc350115df94aa61564
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 653fe67cf96a..6682472fdb8e 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -241,7 +241,7 @@ let
         defaultListen =
           if vhost.listen != [] then vhost.listen
           else
-            let addrs = if vhost.listenAddresses != [] then vhost.listenAddreses else (
+            let addrs = if vhost.listenAddresses != [] then vhost.listenAddresses else (
               [ "0.0.0.0" ] ++ optional enableIPv6 "[::0]"
             );
             in
