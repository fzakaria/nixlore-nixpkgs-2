From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cz-cli: 4.2.4 -> 4.3.0
Date: Fri, 19 May 2023 16:35:21 +0000
Message-ID: <232856.patch.92b522583257@nixpkgs.nixlore.dev>
In-Reply-To: <232856@nixpkgs.nixlore.dev>
References: <232856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232856/commits/92b5225832575b2e91abfc1c1fb42052ce5143a9
X-GitHub-Login: jz8132543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump and repackage with `buildNpmPackage`
---
 .../version-management/cz-cli/default.nix     |   28 +-
 .../cz-cli/generate-dependencies.sh           |    9 -
 .../cz-cli/node-composition.nix               |   17 -
 .../version-management/cz-cli/node-env.nix    |  588 -
 .../cz-cli/node-packages.nix                  | 9432 -----------------
 .../version-management/cz-cli/package.json    |    3 -
 6 files changed, 18 insertions(+), 10059 deletions(-)
 delete mode 100755 pkgs/applications/version-management/cz-cli/generate-dependencies.sh
 delete mode 100644 pkgs/applications/version-management/cz-cli/node-composition.nix
 delete mode 100644 pkgs/applications/version-management/cz-cli/node-env.nix
 delete mode 100644 pkgs/applications/version-management/cz-cli/node-packages.nix
 delete mode 100644 pkgs/applications/version-management/cz-cli/package.json

[nixlore: this patch is 388850 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/cz-cli/default.nix b/pkgs/applications/version-management/cz-cli/default.nix
diff --git a/pkgs/applications/version-management/cz-cli/generate-dependencies.sh b/pkgs/applications/version-management/cz-cli/generate-dependencies.sh
diff --git a/pkgs/applications/version-management/cz-cli/node-composition.nix b/pkgs/applications/version-management/cz-cli/node-composition.nix
diff --git a/pkgs/applications/version-management/cz-cli/node-env.nix b/pkgs/applications/version-management/cz-cli/node-env.nix
diff --git a/pkgs/applications/version-management/cz-cli/node-packages.nix b/pkgs/applications/version-management/cz-cli/node-packages.nix
diff --git a/pkgs/applications/version-management/cz-cli/package.json b/pkgs/applications/version-management/cz-cli/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/92b5225832575b2e91abfc1c1fb42052ce5143a9.patch
