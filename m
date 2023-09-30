From: "BridgerB" <6395506+BridgerB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update surrealdb.nix
Date: Sat, 30 Sep 2023 19:34:19 +0000
Message-ID: <258258.patch.186f915ecf0c@nixpkgs.nixlore.dev>
In-Reply-To: <258258@nixpkgs.nixlore.dev>
References: <258258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258258/commits/186f915ecf0c3048a6f3bf8584b07702ed1e8799
X-GitHub-Login: BridgerB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/surrealdb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/surrealdb.nix b/nixos/modules/services/databases/surrealdb.nix
index 28bd97cd731e..1c0c191c7b93 100644
--- a/nixos/modules/services/databases/surrealdb.nix
+++ b/nixos/modules/services/databases/surrealdb.nix
@@ -50,7 +50,7 @@ in {
       extraFlags = mkOption {
         type = types.listOf types.str;
         default = [];
-        example = [ "--allow-all" "--auth" "--user root" "--pass root" ];
+        example = [ "--allow-all" "--auth" "--username root" "--password root" ];
         description = lib.mdDoc ''
           Specify a list of additional command line flags,
           which get escaped and are then passed to surrealdb.
