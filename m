From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rPackages: CRAN and BioC update
Date: Wed, 09 Feb 2022 23:47:18 +0000
Message-ID: <158840.patch.763671ce96b4@nixpkgs.nixlore.dev>
In-Reply-To: <158840@nixpkgs.nixlore.dev>
References: <158840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158840/commits/763671ce96b4cbb25b9d63c4e8caee287efd0202
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/bioc-packages.nix |  32 +-
 pkgs/development/r-modules/cran-packages.nix | 708 ++++++++++---------
 2 files changed, 400 insertions(+), 340 deletions(-)

[nixlore: this patch is 544920 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/763671ce96b4cbb25b9d63c4e8caee287efd0202.patch
