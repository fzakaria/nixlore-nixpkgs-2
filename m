From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: update cran and bioc packages
Date: Mon, 10 May 2021 01:59:57 +0000
Message-ID: <122409.patch.b7e08bf81719@nixpkgs.nixlore.dev>
In-Reply-To: <122409@nixpkgs.nixlore.dev>
References: <122409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122409/commits/b7e08bf817193996a8cd4ea3bb476918537b4876
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix or remove packages that had broken
during the update.
---
 .../r-modules/bioc-annotation-packages.nix    |  309 +-
 .../r-modules/bioc-experiment-packages.nix    |  789 +-
 pkgs/development/r-modules/bioc-packages.nix  | 3808 ++++-----
 pkgs/development/r-modules/cran-packages.nix  | 7292 +++++++++--------
 pkgs/development/r-modules/default.nix        |   27 +-
 5 files changed, 6493 insertions(+), 5732 deletions(-)

[nixlore: this patch is 4062584 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b7e08bf817193996a8cd4ea3bb476918537b4876.patch
