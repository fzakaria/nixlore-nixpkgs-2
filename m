From: "Marat Nepomnyashy" <maratbn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added description text for the 'createLocally' option of the 'wordpress' service regarding that this option works with socket authentication only.
Date: Wed, 02 Jun 2021 04:18:30 +0000
Message-ID: <125329.patch.5bc25c00c1bb@nixpkgs.nixlore.dev>
In-Reply-To: <125329@nixpkgs.nixlore.dev>
References: <125329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125329/commits/5bc25c00c1bbb5b400426e21d6cb3f57e3954651
X-GitHub-Login: maratbn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 775ecb3acaf0..16593c520add 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -206,7 +206,7 @@ let
           createLocally = mkOption {
             type = types.bool;
             default = true;
-            description = "Create the database and database user locally.";
+            description = "Create the database and database user locally. Works with socket authentication only.";
           };
         };
 
