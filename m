From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/nginx: use literal example
Date: Sun, 04 Apr 2021 06:26:16 +0000
Message-ID: <118447.patch.c77078f0f001@nixpkgs.nixlore.dev>
In-Reply-To: <118447@nixpkgs.nixlore.dev>
References: <118447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118447/commits/c77078f0f001c8438c48a6a2ae22327b84374553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 42d4625d3838..5542dc39b61f 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -677,14 +677,14 @@ in
           Defines a group of servers to use as proxy target.
         '';
         default = {};
-        example = {
+        example = literalExample ''
           "backend_server" = {
             servers = { "127.0.0.1:8000" = {}; };
             extraConfig = ''
               keepalive 16;
             '';
           };
-        };
+        ''
       };
 
       virtualHosts = mkOption {
