From: "Radu Andries" <me@admiral0.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginx: enhance defaultPort documentation
Date: Thu, 28 Jul 2022 21:31:21 +0000
Message-ID: <183492.patch.0232edc0a4ea@nixpkgs.nixlore.dev>
In-Reply-To: <183492@nixpkgs.nixlore.dev>
References: <183492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183492/commits/0232edc0a4ea10e499b6261a57a66d6082a6c957
X-GitHub-Login: admiral0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bernardo Meurer <bernardo@meurer.org>
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 813a2cd410bb..468f963a41a8 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -460,7 +460,7 @@ in
         default = 80;
         example = literalExpression ''80'';
         description = "
-          Default port for the server
+          Default HTTP port for the server
         ";
       };
 
