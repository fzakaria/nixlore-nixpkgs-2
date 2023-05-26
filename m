From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] surrealdb-migrations: cleanup
Date: Fri, 26 May 2023 23:19:43 +0000
Message-ID: <234320.patch.74d778f34634@nixpkgs.nixlore.dev>
In-Reply-To: <234320@nixpkgs.nixlore.dev>
References: <234320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234320/commits/74d778f34634f13ca0f36502cbf62b86b2d02ebd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/surrealdb-migrations/default.nix        | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/tools/database/surrealdb-migrations/default.nix b/pkgs/development/tools/database/surrealdb-migrations/default.nix
index 79711bc2a2d5..cc7254345d98 100644
--- a/pkgs/development/tools/database/surrealdb-migrations/default.nix
+++ b/pkgs/development/tools/database/surrealdb-migrations/default.nix
@@ -24,13 +24,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-1+cvOhDeH9vx/8J1RwKLPdkBmqBKFmbNXv3H44pZfj0=";
 
-
-  # nativeBuildInputs = [
-  #   pkg-config
-  #   # needed on top of LIBCLANG_PATH to compile rquickjs
-  #   llvmPackages.clang
-  # ];
-
   buildInputs = [ ]
     ++ lib.optionals stdenv.isDarwin [ Security ];
 
