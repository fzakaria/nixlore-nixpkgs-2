From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] rPackages: CRAN and BioC update
Date: Tue, 07 Dec 2021 07:56:14 +0000
Message-ID: <149281.patch.b9adefed54ba@nixpkgs.nixlore.dev>
In-Reply-To: <149281@nixpkgs.nixlore.dev>
References: <149281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149281/commits/b9adefed54bafed3940510f4062427ca2738a8b4
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    6 +-
 .../r-modules/bioc-experiment-packages.nix    |    8 +-
 pkgs/development/r-modules/bioc-packages.nix  |   89 +-
 pkgs/development/r-modules/cran-packages.nix  | 1067 +++++++++--------
 4 files changed, 645 insertions(+), 525 deletions(-)

[nixlore: this patch is 849392 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b9adefed54bafed3940510f4062427ca2738a8b4.patch
