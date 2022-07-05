From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages: CRAN and BioC update
Date: Tue, 05 Jul 2022 23:56:46 +0000
Message-ID: <180294.patch.09528e6db80e@nixpkgs.nixlore.dev>
In-Reply-To: <180294@nixpkgs.nixlore.dev>
References: <180294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180294/commits/09528e6db80e34dbc764550c8cb1f6383f26168f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    1 +
 .../r-modules/bioc-experiment-packages.nix    |   10 +-
 pkgs/development/r-modules/bioc-packages.nix  |  280 +-
 pkgs/development/r-modules/cran-packages.nix  | 4304 +++++++++--------
 4 files changed, 2427 insertions(+), 2168 deletions(-)

[nixlore: this patch is 2657694 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/09528e6db80e34dbc764550c8cb1f6383f26168f.patch
