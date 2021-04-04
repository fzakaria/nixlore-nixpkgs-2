From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update nixos/modules/services/web-servers/nginx/default.nix
Date: Sun, 04 Apr 2021 06:26:17 +0000
Message-ID: <118447.patch.7254a80ee1d9@nixpkgs.nixlore.dev>
In-Reply-To: <118447@nixpkgs.nixlore.dev>
References: <118447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118447/commits/7254a80ee1d9e9c990c857f8d1b4d089566e5b58
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 5542dc39b61f..3466adb78cad 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -684,7 +684,7 @@ in
               keepalive 16;
             '';
           };
-        ''
+        '';
       };
 
       virtualHosts = mkOption {
