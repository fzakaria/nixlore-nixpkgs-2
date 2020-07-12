From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: init at 4.2.1
Date: Sun, 12 Jul 2020 09:01:53 +0000
Message-ID: <92988.patch.c66bd4b04dbc@nixpkgs.nixlore.dev>
In-Reply-To: <92988@nixpkgs.nixlore.dev>
References: <92988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92988/commits/c66bd4b04dbc90dcc875a5f6288961aaef32ebbf
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

[nixlore: this patch is 373032 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
diff --git a/pkgs/applications/version-management/commitizen/generate-dependencies.sh b/pkgs/applications/version-management/commitizen/generate-dependencies.sh
diff --git a/pkgs/applications/version-management/commitizen/node-composition.nix b/pkgs/applications/version-management/commitizen/node-composition.nix
diff --git a/pkgs/applications/version-management/commitizen/node-env.nix b/pkgs/applications/version-management/commitizen/node-env.nix
diff --git a/pkgs/applications/version-management/commitizen/node-packages.nix b/pkgs/applications/version-management/commitizen/node-packages.nix
diff --git a/pkgs/applications/version-management/commitizen/package.json b/pkgs/applications/version-management/commitizen/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c66bd4b04dbc90dcc875a5f6288961aaef32ebbf.patch
