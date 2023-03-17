From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rPackages: CRAN and BioC update
Date: Fri, 17 Mar 2023 10:04:29 +0000
Message-ID: <221625.patch.0c0c6908b9cc@nixpkgs.nixlore.dev>
In-Reply-To: <221625@nixpkgs.nixlore.dev>
References: <221625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221625/commits/0c0c6908b9ccc81350f86640dc07ad78981431a1
X-GitHub-Login: savyajha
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
