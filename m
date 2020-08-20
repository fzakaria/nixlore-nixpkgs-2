From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: bioc and cran update
Date: Thu, 20 Aug 2020 06:48:08 +0000
Message-ID: <95836.patch.6bec22ee40bb@nixpkgs.nixlore.dev>
In-Reply-To: <95836@nixpkgs.nixlore.dev>
References: <95836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95836/commits/6bec22ee40bb2b28bf5efd7f34cd1bdd8bad81ae
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  389 +-
 .../r-modules/bioc-experiment-packages.nix    |  750 +-
 pkgs/development/r-modules/bioc-packages.nix  | 3516 ++++-----
 pkgs/development/r-modules/cran-packages.nix  | 6259 +++++++++--------
 pkgs/development/r-modules/default.nix        |   45 +-
 .../r-modules/generate-r-packages.R           |    2 +-
 6 files changed, 5910 insertions(+), 5051 deletions(-)

[nixlore: this patch is 3634576 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R

The whole patch: https://github.com/NixOS/nixpkgs/commit/6bec22ee40bb2b28bf5efd7f34cd1bdd8bad81ae.patch
