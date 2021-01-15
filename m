From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Consistently use 'lib' instead of 'stdenv.lib' in the Haskell infrastructure.
Date: Fri, 15 Jan 2021 20:20:10 +0000
Message-ID: <109474.patch.c3792f6cddc7@nixpkgs.nixlore.dev>
In-Reply-To: <109474@nixpkgs.nixlore.dev>
References: <109474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109474/commits/c3792f6cddc71ba348e018406f125503d088c405
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/108938.
---
 .../haskell-modules/hackage-packages.nix      | 48354 ++++++++--------
 .../haskell-modules/initial-packages.nix      |     2 +-
 .../haskell-modules/make-package-set.nix      |    10 +-
 3 files changed, 24185 insertions(+), 24181 deletions(-)

[nixlore: this patch is 5622015 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/initial-packages.nix b/pkgs/development/haskell-modules/initial-packages.nix
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c3792f6cddc71ba348e018406f125503d088c405.patch
