From: "Michael Faille" <michael@faille.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall: init at 1.0.8 on all packages
Date: Thu, 30 Jul 2020 06:08:17 +0000
Message-ID: <94215.patch.46ea069d9eea@nixpkgs.nixlore.dev>
In-Reply-To: <94215@nixpkgs.nixlore.dev>
References: <94215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94215/commits/46ea069d9eea2e9a00240ece3658736e84304ba2
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8344ae403194..09080cf38a7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9631,6 +9631,8 @@ in
 
   dhall-json = haskell.lib.justStaticExecutables haskellPackages.dhall-json;
 
+  dhall-lsp-server = haskell.lib.justStaticExecutables haskellPackages.dhall-lsp-server;
+
   dhall-text = haskell.lib.justStaticExecutables haskellPackages.dhall-text;
 
   dhallPackages = callPackages ./dhall-packages.nix { };
