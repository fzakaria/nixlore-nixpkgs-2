From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: rename to cz-cli to follow upstream
Date: Mon, 03 Jan 2022 17:39:52 +0000
Message-ID: <153360.patch.ba8ae636862b@nixpkgs.nixlore.dev>
In-Reply-To: <153360@nixpkgs.nixlore.dev>
References: <153360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153360/commits/ba8ae636862bc9a27615f9a8e4fd9287372b1f71
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/commitizen/default.nix |   17 -
 .../commitizen/generate-dependencies.sh       |    9 -
 .../commitizen/node-composition.nix           |   17 -
 .../commitizen/node-env.nix                   |  588 -
 .../commitizen/node-packages.nix              | 9432 -----------------
 .../commitizen/package.json                   |    3 -
 .../version-management/cz-cli/default.nix     |   18 +
 .../cz-cli/generate-dependencies.sh           |    9 +
 .../cz-cli/node-composition.nix               |   17 +
 .../version-management/cz-cli/node-env.nix    |  588 +
 .../cz-cli/node-packages.nix                  | 9432 +++++++++++++++++
 .../version-management/cz-cli/package.json    |    3 +
 pkgs/top-level/all-packages.nix               |    2 +-
 13 files changed, 10068 insertions(+), 10067 deletions(-)
 delete mode 100644 pkgs/applications/version-management/commitizen/default.nix
 delete mode 100755 pkgs/applications/version-management/commitizen/generate-dependencies.sh
 delete mode 100644 pkgs/applications/version-management/commitizen/node-composition.nix
 delete mode 100644 pkgs/applications/version-management/commitizen/node-env.nix
 delete mode 100644 pkgs/applications/version-management/commitizen/node-packages.nix
 delete mode 100644 pkgs/applications/version-management/commitizen/package.json
 create mode 100644 pkgs/applications/version-management/cz-cli/default.nix
 create mode 100755 pkgs/applications/version-management/cz-cli/generate-dependencies.sh
 create mode 100644 pkgs/applications/version-management/cz-cli/node-composition.nix
 create mode 100644 pkgs/applications/version-management/cz-cli/node-env.nix
 create mode 100644 pkgs/applications/version-management/cz-cli/node-packages.nix
 create mode 100644 pkgs/applications/version-management/cz-cli/package.json

[nixlore: this patch is 777246 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
diff --git a/pkgs/applications/version-management/commitizen/generate-dependencies.sh b/pkgs/applications/version-management/commitizen/generate-dependencies.sh
diff --git a/pkgs/applications/version-management/commitizen/node-composition.nix b/pkgs/applications/version-management/commitizen/node-composition.nix
diff --git a/pkgs/applications/version-management/commitizen/node-env.nix b/pkgs/applications/version-management/commitizen/node-env.nix
diff --git a/pkgs/applications/version-management/commitizen/node-packages.nix b/pkgs/applications/version-management/commitizen/node-packages.nix
diff --git a/pkgs/applications/version-management/commitizen/package.json b/pkgs/applications/version-management/commitizen/package.json
diff --git a/pkgs/applications/version-management/cz-cli/default.nix b/pkgs/applications/version-management/cz-cli/default.nix
diff --git a/pkgs/applications/version-management/cz-cli/generate-dependencies.sh b/pkgs/applications/version-management/cz-cli/generate-dependencies.sh
diff --git a/pkgs/applications/version-management/cz-cli/node-composition.nix b/pkgs/applications/version-management/cz-cli/node-composition.nix
diff --git a/pkgs/applications/version-management/cz-cli/node-env.nix b/pkgs/applications/version-management/cz-cli/node-env.nix
diff --git a/pkgs/applications/version-management/cz-cli/node-packages.nix b/pkgs/applications/version-management/cz-cli/node-packages.nix
diff --git a/pkgs/applications/version-management/cz-cli/package.json b/pkgs/applications/version-management/cz-cli/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ba8ae636862bc9a27615f9a8e4fd9287372b1f71.patch
