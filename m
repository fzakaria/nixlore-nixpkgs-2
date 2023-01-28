From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/65] haskellPackages.pandoc-{cli,crossref}: Make maralorn maintainer
Date: Sat, 28 Jan 2023 06:29:54 +0000
Message-ID: <213089.patch.6af08442d676@nixpkgs.nixlore.dev>
In-Reply-To: <213089@nixpkgs.nixlore.dev>
References: <213089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213089/commits/6af08442d676440e6495b310871abe3067128809
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 9802708ee6c6..e7f1671af514 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -310,6 +310,8 @@ package-maintainers:
     - matrix-client
     - optics
     - pandoc
+    - pandoc-cli
+    - pandoc-crossref
     - paths
     - postgresql-simple
     - purebred-email
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 1bd8b0bb95d4..df6f3890a734 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -213037,6 +213037,7 @@ self: {
        description = "Conversion between documentation formats";
        license = lib.licenses.gpl2Plus;
        mainProgram = "pandoc";
+       maintainers = [ lib.maintainers.maralorn ];
      }) {};
 
   "pandoc-crossref" = callPackage
@@ -213074,6 +213075,7 @@ self: {
        description = "Pandoc filter for cross-references";
        license = lib.licenses.gpl2Only;
        mainProgram = "pandoc-crossref";
+       maintainers = [ lib.maintainers.maralorn ];
      }) {};
 
   "pandoc-csv2table" = callPackage
