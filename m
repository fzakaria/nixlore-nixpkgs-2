From: "Christoph Charles" <23055925+christophcharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gogs: fix deprecations for 0.13.0
Date: Sun, 30 Jul 2023 13:59:14 +0000
Message-ID: <246193.patch.43d1c4d782a7@nixpkgs.nixlore.dev>
In-Reply-To: <246193@nixpkgs.nixlore.dev>
References: <246193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246193/commits/43d1c4d782a7a28c55f973ff063388c53f6fbd79
X-GitHub-Login: christophcharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed ROOT_URL to EXTERNAL_URL.
---
 nixos/modules/services/misc/gogs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
index dabcdc486688..9bf7e4aab814 100644
--- a/nixos/modules/services/misc/gogs.nix
+++ b/nixos/modules/services/misc/gogs.nix
@@ -25,7 +25,7 @@ let
     DOMAIN = ${cfg.domain}
     HTTP_ADDR = ${cfg.httpAddress}
     HTTP_PORT = ${toString cfg.httpPort}
-    ROOT_URL = ${cfg.rootUrl}
+    EXTERNAL_URL = ${cfg.rootUrl}
 
     [session]
     COOKIE_NAME = session
