From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/93] haskellPackages: clear broken and transitive broken package lists
Date: Thu, 17 Aug 2023 09:01:52 +0000
Message-ID: <249708.patch.38606a7b72df@nixpkgs.nixlore.dev>
In-Reply-To: <249708@nixpkgs.nixlore.dev>
References: <249708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249708/commits/38606a7b72dfc0aec9e8b9fa4adaf4f4a2ec25a7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means we'll test all packages on Hydra again which will gain us an
up to date list of broken packages. Hopefully some upstream projects
have addressed compatibility issues with Stackage LTS 21 and GHC 9.4.
---
 .../configuration-hackage2nix/broken.yaml     |  6514 +-----
 .../transitive-broken.yaml                    |  4660 +---
 .../haskell-modules/hackage-packages.nix      | 17653 ----------------
 3 files changed, 2 insertions(+), 28825 deletions(-)

[nixlore: this patch is 3359148 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/38606a7b72dfc0aec9e8b9fa4adaf4f4a2ec25a7.patch
