From: "Daniel Rolls" <daniel.rolls.27@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.shellify: add me as a maintainer
Date: Sat, 29 Jul 2023 21:46:08 +0000
Message-ID: <246105.patch.031713a8ea8b@nixpkgs.nixlore.dev>
In-Reply-To: <246105@nixpkgs.nixlore.dev>
References: <246105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246105/commits/031713a8ea8bf28405d5a1399f8a201f42d7a230
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ++++++
 .../haskell-modules/configuration-hackage2nix/main.yaml     | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a277b932278d..3065fd7f7a31 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3709,6 +3709,12 @@
     githubId = 1298344;
     name = "Daniel Fullmer";
   };
+  danielrolls = {
+    email = "daniel.rolls.27@googlemail.com";
+    github = "danielrolls";
+    githubId = 50051176;
+    name = "Daniel Rolls";
+  };
   daniyalsuri6 = {
     email = "daniyal.suri@gmail.com";
     github = "daniyalsuri6";
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 3bbe91c4bd75..8a2f915405b2 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -169,6 +169,8 @@ package-maintainers:
     - ghc-vis
     - patat
     - svgcairo
+  danielrolls:
+    - shellify
   domenkozar:
     - cachix
     - cachix-api
