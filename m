From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] plausible: fix yarndeps sha256
Date: Fri, 17 Sep 2021 05:59:35 +0000
Message-ID: <138233.patch.f56977fad7bf@nixpkgs.nixlore.dev>
In-Reply-To: <138233@nixpkgs.nixlore.dev>
References: <138233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138233/commits/f56977fad7bf8c9e54698010d8a07dcbd8c363f7
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index 469e7d8f58ef..5e1eb03e8ecf 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -52,7 +52,7 @@ let
       substituteInPlace package-lock.json  --replace "../deps/phoenix" "./phoenix"
     '';
 
-    nodeModulesSha256 = "sha256-1QcV8TiVBQjl9yB5m3SRnap1JChhKnWTw7GY2s4Jw6s=";
+    nodeModulesSha256 = "sha256-QPnbucLqiL/N8ktudTb9ejX5he+ML4bACQoKoWi7T9A=";
   };
 in
 beamPackages.mixRelease {
