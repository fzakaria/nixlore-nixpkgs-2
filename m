From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/strings: fix quoting of example
Date: Wed, 27 Apr 2022 08:13:17 +0000
Message-ID: <170583.patch.535997fa52e1@nixpkgs.nixlore.dev>
In-Reply-To: <170583@nixpkgs.nixlore.dev>
References: <170583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170583/commits/535997fa52e1a407bf5037ff974bbe2dba0e5942
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index bad8f53fa565..d3ef748fb71e 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -350,7 +350,7 @@ rec {
 
      Example:
        ''
-         ${toShellVar foo "some string"}
+         ${toShellVar "foo" "some string"}
          [[ "$foo" == "some string" ]]
        ''
   */
