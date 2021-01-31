From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx module: fix typo in proxyWebsockets description
Date: Sun, 31 Jan 2021 20:36:22 +0000
Message-ID: <111493.patch.516db5254c64@nixpkgs.nixlore.dev>
In-Reply-To: <111493@nixpkgs.nixlore.dev>
References: <111493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111493/commits/516db5254c642d7cacecd07a0270b03d9e6af3e5
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e31dc1c5f6ae3b8b5a90276f80ff6d0bd8fef7d0)
---
 nixos/modules/services/web-servers/nginx/location-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index 3d9e391ecf20..479ef707e89c 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -24,7 +24,7 @@ with lib;
       default = false;
       example = true;
       description = ''
-        Whether to supporty proxying websocket connections with HTTP/1.1.
+        Whether to support proxying websocket connections with HTTP/1.1.
       '';
     };
 
