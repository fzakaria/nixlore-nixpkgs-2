From: "Rafal Proszowski" <paroxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/misc/sonarr.nix
Date: Wed, 26 Oct 2022 09:38:07 +0000
Message-ID: <197872.patch.814a09a87a51@nixpkgs.nixlore.dev>
In-Reply-To: <197872@nixpkgs.nixlore.dev>
References: <197872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197872/commits/814a09a87a51dd77b2ac3548ad24a6ed982c6d43
X-GitHub-Login: paroxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Winter <winter@winter.cafe>
---
 nixos/modules/services/misc/sonarr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
index 3e2a72c5d592..65c51d9677d9 100644
--- a/nixos/modules/services/misc/sonarr.nix
+++ b/nixos/modules/services/misc/sonarr.nix
@@ -40,7 +40,7 @@ in
         type = types.package;
         default = pkgs.sonarr;
         defaultText = literalExpression "pkgs.sonarr";
-        description = ''
+        description = lib.mdDoc ''
           Sonarr package to use.
         '';
       };
