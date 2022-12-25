From: "Shiva Kaul" <shiva.kaul@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix whitespace
Date: Sun, 25 Dec 2022 21:08:17 +0000
Message-ID: <207736.patch.559ccde365d8@nixpkgs.nixlore.dev>
In-Reply-To: <207736@nixpkgs.nixlore.dev>
References: <207736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207736/commits/559ccde365d8e3803a2aad2d1c5b76eb02e85f11
X-GitHub-Login: shivak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index ad34b123ea51..1c16a5007291 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -532,7 +532,7 @@ in
           '';
 
         # Wait for PostgreSQL to be ready to accept connections.
-        postStart = let  
+        postStart = let
           host = if (cfg.socketDir == null) then "" else "--host=${toString cfg.socketDir}";
           in ''
             PSQL="psql --port=${toString cfg.port} ${host}"
