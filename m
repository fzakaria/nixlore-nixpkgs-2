From: "Joe Edmonds" <joe-github-com@elem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix typo
Date: Tue, 06 Jun 2023 17:04:27 +0000
Message-ID: <236309.patch.d55a1451f8d5@nixpkgs.nixlore.dev>
In-Reply-To: <236309@nixpkgs.nixlore.dev>
References: <236309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236309/commits/d55a1451f8d51528096176de2dab5322a0df4ed0
X-GitHub-Login: joee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minor grammar/typo fix
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index f5fa2ef5f866..6bda047165c4 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -651,7 +651,7 @@ in
           Configuration lines appended to the generated Nginx
           configuration file. Commonly used by different modules
           providing http snippets. {option}`appendConfig`
-          can be specified more than once and it's value will be
+          can be specified more than once and its value will be
           concatenated (contrary to {option}`config` which
           can be set only once).
         '';
