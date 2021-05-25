From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/redis: set port type to `types.port`
Date: Tue, 25 May 2021 17:35:55 +0000
Message-ID: <124404.patch.0cde374a7604@nixpkgs.nixlore.dev>
In-Reply-To: <124404@nixpkgs.nixlore.dev>
References: <124404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124404/commits/0cde374a7604821ceddd24d06ae21e44de59d04c
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/redis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index c4d51958e239..9c0740f28c9b 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -52,7 +52,7 @@ in {
       };
 
       port = mkOption {
-        type = types.int;
+        type = types.port;
         default = 6379;
         description = "The port for Redis to listen to.";
       };
