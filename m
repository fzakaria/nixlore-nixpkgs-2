From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: init at 4.2.1
Date: Sat, 12 Sep 2020 13:02:48 +0000
Message-ID: <97842.patch.2c08b7bc75f1@nixpkgs.nixlore.dev>
In-Reply-To: <97842@nixpkgs.nixlore.dev>
References: <97842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97842/commits/2c08b7bc75f167923c7e77047895ad0a790b1001
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c66bd4b04dbc90dcc875a5f6288961aaef32ebbf)
---
 .../version-management/commitizen/default.nix |   17 +
 .../commitizen/generate-dependencies.sh       |    9 +
 .../commitizen/node-composition.nix           |   17 +
 .../commitizen/node-env.nix                   |  542 +
 .../commitizen/node-packages.nix              | 9071 +++++++++++++++++
 .../commitizen/package.json                   |    3 +
 pkgs/top-level/all-packages.nix               |    2 +
 7 files changed, 9661 insertions(+)
 create mode 100644 pkgs/applications/version-management/commitizen/default.nix
 create mode 100755 pkgs/applications/version-management/commitizen/generate-dependencies.sh
 create mode 100644 pkgs/applications/version-management/commitizen/node-composition.nix
 create mode 100644 pkgs/applications/version-management/commitizen/node-env.nix
 create mode 100644 pkgs/applications/version-management/commitizen/node-packages.nix
 create mode 100644 pkgs/applications/version-management/commitizen/package.json

[nixlore: this patch is 373101 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
diff --git a/pkgs/applications/version-management/commitizen/generate-dependencies.sh b/pkgs/applications/version-management/commitizen/generate-dependencies.sh
diff --git a/pkgs/applications/version-management/commitizen/node-composition.nix b/pkgs/applications/version-management/commitizen/node-composition.nix
diff --git a/pkgs/applications/version-management/commitizen/node-env.nix b/pkgs/applications/version-management/commitizen/node-env.nix
diff --git a/pkgs/applications/version-management/commitizen/node-packages.nix b/pkgs/applications/version-management/commitizen/node-packages.nix
diff --git a/pkgs/applications/version-management/commitizen/package.json b/pkgs/applications/version-management/commitizen/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2c08b7bc75f167923c7e77047895ad0a790b1001.patch
