From: "Joe Edmonds" <joe-github-com@elem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/web-servers/nginx/default.nix: fix minor typo
Date: Tue, 06 Jun 2023 17:13:11 +0000
Message-ID: <236311.patch.f87892b50b33@nixpkgs.nixlore.dev>
In-Reply-To: <236311@nixpkgs.nixlore.dev>
References: <236311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236311/commits/f87892b50b335a276bd7275057ae3953980dff3b
X-GitHub-Login: joee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 12ccba164738..e87159ba99c7 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -713,7 +713,7 @@ in
           Configuration lines appended to the generated Nginx
           configuration file. Commonly used by different modules
           providing http snippets. {option}`appendConfig`
-          can be specified more than once and it's value will be
+          can be specified more than once and its value will be
           concatenated (contrary to {option}`config` which
           can be set only once).
         '';
