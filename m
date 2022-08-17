From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rPackages: CRAN and BioC update
Date: Wed, 17 Aug 2022 21:15:53 +0000
Message-ID: <187170.patch.d7bf754c96ad@nixpkgs.nixlore.dev>
In-Reply-To: <187170@nixpkgs.nixlore.dev>
References: <187170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187170/commits/d7bf754c96ada0532e784538a63d8fb8f0aaf9de
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    6 +-
 .../r-modules/bioc-experiment-packages.nix    |    8 +-
 pkgs/development/r-modules/bioc-packages.nix  |  160 +-
 pkgs/development/r-modules/cran-packages.nix  | 3045 +++++++++--------
 4 files changed, 1702 insertions(+), 1517 deletions(-)

[nixlore: this patch is 1997801 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d7bf754c96ada0532e784538a63d8fb8f0aaf9de.patch
