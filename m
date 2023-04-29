From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/47] haskellPackages: Revert wrongly trimmed transitive-broken.yaml
Date: Sat, 29 Apr 2023 18:49:26 +0000
Message-ID: <228965.patch.f45d05f42d35@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965/commits/f45d05f42d35868954093da4998bb01ca826f841
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../transitive-broken.yaml                    | 4308 +++++++++++++++++
 .../haskell-modules/hackage-packages.nix      | 4267 ++++++++++++++++
 2 files changed, 8575 insertions(+)

[nixlore: this patch is 1175783 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f45d05f42d35868954093da4998bb01ca826f841.patch
