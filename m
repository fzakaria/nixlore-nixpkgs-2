From: "James Williams" <james@berserksystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: typo (enries -> entries)
Date: Mon, 30 Jan 2023 19:13:34 +0000
Message-ID: <213626.patch.18ab2268cd97@nixpkgs.nixlore.dev>
In-Reply-To: <213626@nixpkgs.nixlore.dev>
References: <213626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213626/commits/18ab2268cd97140bd7e76d41ff38f45661ca49f4
X-GitHub-Login: jamesreprise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index c723b962c847..2e3a4e79e2ba 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -117,7 +117,7 @@ let
       # used by most other Linux distributions by default.
       include ${pkgs.mailcap}/etc/nginx/mime.types;
       # When recommendedOptimisation is disabled nginx fails to start because the mailmap mime.types database
-      # contains 1026 enries and the default is only 1024. Setting to a higher number to remove the need to
+      # contains 1026 entries and the default is only 1024. Setting to a higher number to remove the need to
       # overwrite it because nginx does not allow duplicated settings.
       types_hash_max_size 4096;
 
