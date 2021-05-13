From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ackee: init at 3.1.1
Date: Thu, 13 May 2021 12:21:41 +0000
Message-ID: <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
In-Reply-To: <122822@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822/commits/c86a9a31d34d20376eb25d8a340a0d12a88bf8bc
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml |    8 +
 .../manual/release-notes/rl-2111.section.md   |    2 +
 nixos/modules/module-list.nix                 |    1 +
 nixos/modules/services/web-apps/ackee.nix     |  133 +
 nixos/tests/ackee.nix                         |   55 +
 nixos/tests/all-tests.nix                     |    1 +
 pkgs/servers/web-apps/ackee/default.nix       |   72 +
 pkgs/servers/web-apps/ackee/package.json      |  114 +
 pkgs/servers/web-apps/ackee/yarn.nix          | 8949 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 10 files changed, 9337 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/ackee.nix
 create mode 100644 nixos/tests/ackee.nix
 create mode 100644 pkgs/servers/web-apps/ackee/default.nix
 create mode 100644 pkgs/servers/web-apps/ackee/package.json
 create mode 100644 pkgs/servers/web-apps/ackee/yarn.nix

[nixlore: this patch is 374609 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/ackee.nix b/nixos/modules/services/web-apps/ackee.nix
diff --git a/nixos/tests/ackee.nix b/nixos/tests/ackee.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/pkgs/servers/web-apps/ackee/default.nix b/pkgs/servers/web-apps/ackee/default.nix
diff --git a/pkgs/servers/web-apps/ackee/package.json b/pkgs/servers/web-apps/ackee/package.json
diff --git a/pkgs/servers/web-apps/ackee/yarn.nix b/pkgs/servers/web-apps/ackee/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c86a9a31d34d20376eb25d8a340a0d12a88bf8bc.patch
