From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mastodon: Add myself as maintainer
Date: Mon, 21 Nov 2022 11:05:20 +0000
Message-ID: <202180.patch.143488d105db@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180/commits/143488d105dbbe1c3d3bea6efc09946c908e1016
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index aa7e2a9c7e9d..cc1fb48cecba 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -721,6 +721,6 @@ in {
     users.groups.${cfg.group}.members = lib.optional cfg.configureNginx config.services.nginx.user;
   };
 
-  meta.maintainers = with lib.maintainers; [ happy-river erictapen ];
+  meta.maintainers = with lib.maintainers; [ happy-river erictapen turion ];
 
 }
