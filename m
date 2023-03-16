From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] rPackages: CRAN and BioC update
Date: Thu, 16 Mar 2023 21:23:23 +0000
Message-ID: <221546.patch.0c0c6908b9cc@nixpkgs.nixlore.dev>
In-Reply-To: <221546@nixpkgs.nixlore.dev>
References: <221546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221546/commits/0c0c6908b9ccc81350f86640dc07ad78981431a1
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |   11 +-
 .../r-modules/bioc-experiment-packages.nix    |   10 +-
 pkgs/development/r-modules/bioc-packages.nix  |  440 +-
 pkgs/development/r-modules/cran-packages.nix  | 5687 +++++++++--------
 4 files changed, 3321 insertions(+), 2827 deletions(-)

[nixlore: this patch is 3320500 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0c0c6908b9ccc81350f86640dc07ad78981431a1.patch
