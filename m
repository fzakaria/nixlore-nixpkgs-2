From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/87] haskellPackages.plots: unmark as broken
Date: Mon, 03 May 2021 21:39:17 +0000
Message-ID: <121627.patch.5ca8d3570ead@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/5ca8d3570eadcccf60c20e8411159aca234e766d
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 17d181823375..80e1f355bffe 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -9088,7 +9088,6 @@ broken-packages:
   - plot-gtk3
   - Plot-ho-matic
   - plot-lab
-  - plots
   - PlslTools
   - plugins
   - plugins-auto
