From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.cabal2nix-unstable: 2022-04-27 -> 2022-06-16
Date: Thu, 16 Jun 2022 16:52:47 +0000
Message-ID: <177901.patch.067dee3d83ea@nixpkgs.nixlore.dev>
In-Reply-To: <177901@nixpkgs.nixlore.dev>
References: <177901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177901/commits/067dee3d83ea37073e82e35e39f3bc58405b8964
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we are not yet taking advantage of the new platform handling
properly which is why the diff looks odd in places.
---
 .../haskell-modules/cabal2nix-unstable.nix    |    6 +-
 .../haskell-modules/hackage-packages.nix      | 4405 ++++++++++++++---
 .../haskell-modules/non-hackage-packages.nix  |    4 +-
 3 files changed, 3762 insertions(+), 653 deletions(-)

[nixlore: this patch is 960712 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable.nix b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/067dee3d83ea37073e82e35e39f3bc58405b8964.patch
