From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 12:01:20 +0000
Message-ID: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887/commits/a2fa0691038f9012c1744652583736d5f9b9b87f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/rstudio/clang-location.patch      |   66 +-
 pkgs/applications/editors/rstudio/default.nix |  282 +-
 .../applications/editors/rstudio/package.json |   83 +
 .../editors/rstudio/r-location.patch          |   35 +-
 pkgs/applications/editors/rstudio/yarn.lock   | 3835 +++++++++++++++
 .../applications/editors/rstudio/yarndeps.nix | 4373 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    4 +-
 7 files changed, 8538 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/applications/editors/rstudio/package.json
 create mode 100644 pkgs/applications/editors/rstudio/yarn.lock
 create mode 100644 pkgs/applications/editors/rstudio/yarndeps.nix

[nixlore: this patch is 353889 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/rstudio/clang-location.patch b/pkgs/applications/editors/rstudio/clang-location.patch
diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
diff --git a/pkgs/applications/editors/rstudio/package.json b/pkgs/applications/editors/rstudio/package.json
diff --git a/pkgs/applications/editors/rstudio/r-location.patch b/pkgs/applications/editors/rstudio/r-location.patch
diff --git a/pkgs/applications/editors/rstudio/yarn.lock b/pkgs/applications/editors/rstudio/yarn.lock
diff --git a/pkgs/applications/editors/rstudio/yarndeps.nix b/pkgs/applications/editors/rstudio/yarndeps.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a2fa0691038f9012c1744652583736d5f9b9b87f.patch
