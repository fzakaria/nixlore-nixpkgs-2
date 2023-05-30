From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rPackages: CRAN and BioC update
Date: Tue, 30 May 2023 08:03:01 +0000
Message-ID: <234958.patch.7798454aae5d@nixpkgs.nixlore.dev>
In-Reply-To: <234958@nixpkgs.nixlore.dev>
References: <234958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234958/commits/7798454aae5d03fbedf84cbe341cc37b17c59f44
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  100 +-
 .../r-modules/bioc-experiment-packages.nix    |  841 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 4417 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  | 3536 +++++++------
 4 files changed, 4653 insertions(+), 4241 deletions(-)

[nixlore: this patch is 3407476 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7798454aae5d03fbedf84cbe341cc37b17c59f44.patch
