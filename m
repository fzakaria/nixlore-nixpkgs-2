From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/gitea: add indeednotjames as maintainer
Date: Thu, 23 Feb 2023 18:53:55 +0000
Message-ID: <217890.patch.889eb7a31536@nixpkgs.nixlore.dev>
In-Reply-To: <217890@nixpkgs.nixlore.dev>
References: <217890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217890/commits/889eb7a3153647fb27136081f1b44a45eceb16fb
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly, because I (@IndeedNotJames) made a slight change to those tests and intend on
extending them in the future.
---
 nixos/tests/gitea.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 24c84e54fc1d..d856ecca9a13 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -11,7 +11,7 @@ let
   supportedDbTypes = [ "mysql" "postgres" "sqlite3" ];
   makeGiteaTest = type: nameValuePair type (makeTest {
     name = "${giteaPackage.pname}-${type}";
-    meta.maintainers = with maintainers; [ aanderse kolaente ma27 ];
+    meta.maintainers = with maintainers; [ aanderse indeednotjames kolaente ma27 ];
 
     nodes = {
       server = { config, pkgs, ... }: {
