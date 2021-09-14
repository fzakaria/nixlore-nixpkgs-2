From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: cran and bioc package bump
Date: Tue, 14 Sep 2021 05:56:47 +0000
Message-ID: <137751.patch.3595b8484f66@nixpkgs.nixlore.dev>
In-Reply-To: <137751@nixpkgs.nixlore.dev>
References: <137751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137751/commits/3595b8484f66408f687d1bb484a1260e78743b9c
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove deprecated packages:
BayesXsrc
dpa
dynamicGraph
EasyqpcR
OligoSpecificitySystem

Fix package builds for:
httpuv
s2
---
 .../r-modules/bioc-annotation-packages.nix    |   882 +-
 .../r-modules/bioc-experiment-packages.nix    |   794 +-
 pkgs/development/r-modules/bioc-packages.nix  |  3915 ++---
 pkgs/development/r-modules/cran-packages.nix  | 14429 ++++++++--------
 pkgs/development/r-modules/default.nix        |    11 +-
 .../r-modules/patches/BayesXsrc.patch         |    55 -
 6 files changed, 10358 insertions(+), 9728 deletions(-)
 delete mode 100644 pkgs/development/r-modules/patches/BayesXsrc.patch

[nixlore: this patch is 5373946 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
diff --git a/pkgs/development/r-modules/patches/BayesXsrc.patch b/pkgs/development/r-modules/patches/BayesXsrc.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/3595b8484f66408f687d1bb484a1260e78743b9c.patch
