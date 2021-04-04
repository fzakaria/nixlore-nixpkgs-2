From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update nixos/modules/services/web-servers/nginx/default.nix
Date: Sun, 04 Apr 2021 06:26:18 +0000
Message-ID: <118447.patch.ac76a05500e0@nixpkgs.nixlore.dev>
In-Reply-To: <118447@nixpkgs.nixlore.dev>
References: <118447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118447/commits/ac76a05500e08eb94522c9720c2c675320cf4766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 3466adb78cad..387f6ad815c8 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -680,9 +680,9 @@ in
         example = literalExample ''
           "backend_server" = {
             servers = { "127.0.0.1:8000" = {}; };
-            extraConfig = ''
+            extraConfig = ''''
               keepalive 16;
-            '';
+            '''';
           };
         '';
       };
