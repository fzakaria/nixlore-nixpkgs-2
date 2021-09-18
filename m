From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] haskellPackages: freeze current package set
Date: Sat, 18 Sep 2021 11:08:42 +0000
Message-ID: <138407.patch.af1883570763@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407/commits/af1883570763083f72b498bf9fb9f5f11e354c31
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces a lot of rebuilds. This is not due to package
updates, but rather due to cabal file revisions which require the
affected package to be rebuild.

Also removes stackage.yaml which is no longer used on the release-21.05
branch.
---
 .../frozen-packages.yaml                      | 16076 +++++++++
 .../configuration-hackage2nix/stackage.yaml   |  2698 --
 .../haskell-modules/hackage-packages.nix      | 28234 +++++++++++++++-
 3 files changed, 43795 insertions(+), 3213 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
 delete mode 100644 pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml

[nixlore: this patch is 2032470 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/af1883570763083f72b498bf9fb9f5f11e354c31.patch
