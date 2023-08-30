From: "Kyle Conroy" <kyle@conroy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlc: update source repository
Date: Wed, 30 Aug 2023 22:52:51 +0000
Message-ID: <252454.patch.b36d578936a4@nixpkgs.nixlore.dev>
In-Reply-To: <252454@nixpkgs.nixlore.dev>
References: <252454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252454/commits/b36d578936a4673dc48e27ef9acc01981bd9da1a
X-GitHub-Login: kyleconroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository changed to sqlc-dev on github.
---
 pkgs/development/tools/database/sqlc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/sqlc/default.nix b/pkgs/development/tools/database/sqlc/default.nix
index dfe0cac81f891..92a740ac0a7a3 100644
--- a/pkgs/development/tools/database/sqlc/default.nix
+++ b/pkgs/development/tools/database/sqlc/default.nix
@@ -8,7 +8,7 @@ buildGoModule {
   inherit version;
 
   src = fetchFromGitHub {
-    owner = "kyleconroy";
+    owner = "sqlc-dev";
     repo = "sqlc";
     rev    = "v${version}";
     sha256 = "sha256-ITW5jIlNoiW7sl6s5jCVRELglauZzSPmAj3PXVpdIGA=";
