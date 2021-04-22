From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskell.lib.setBuildTargets: fix spelling in doc string
Date: Thu, 22 Apr 2021 18:16:26 +0000
Message-ID: <120249.patch.ba354d5ad802@nixpkgs.nixlore.dev>
In-Reply-To: <120249@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249/commits/ba354d5ad802cdba3bf3d7436385020fa07a30b9
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 682953c3ce9c..b0d036e0e3e8 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -198,7 +198,7 @@ rec {
 
   /* Set a specific build target instead of compiling all targets in the package.
    * For example, imagine we have a .cabal file with a library, and 2 executables "dev" and "server".
-   * We can build only "server" and not wait on the compilation of "dev" by useing setBuildTarget as follows:
+   * We can build only "server" and not wait on the compilation of "dev" by using setBuildTarget as follows:
    *
    *   setBuildTarget (callCabal2nix "thePackageName" thePackageSrc {}) "server"
    *
