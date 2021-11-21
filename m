From: "Jonas Carpay" <jonascarpay@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purenix: add to top-level packages
Date: Sun, 21 Nov 2021 02:07:05 +0000
Message-ID: <146830.patch.3a98364c4b87@nixpkgs.nixlore.dev>
In-Reply-To: <146830@nixpkgs.nixlore.dev>
References: <146830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146830/commits/3a98364c4b8741ca40e0af5597f44e6e12e9922b
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5848e017e372..d24db1c751bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12062,6 +12062,8 @@ with pkgs;
 
   purescript-psa = nodePackages.purescript-psa;
 
+  purenix = haskell.lib.compose.justStaticExecutables haskellPackages.purenix;
+
   spago = callPackage ../development/tools/purescript/spago { };
 
   pulp = nodePackages.pulp;
