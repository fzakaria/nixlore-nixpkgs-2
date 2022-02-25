From: =?utf-8?q?Yannik_R=C3=B6del?= <hey@yannik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: init at 0.65.2
Date: Fri, 25 Feb 2022 09:02:25 +0000
Message-ID: <161805.patch.9898e975af5a@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805/commits/9898e975af5a0ccb6604553a7b22d5f0db2b9033
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |     7 +
 .../manual/release-notes/rl-2211.section.md   |     2 +
 nixos/modules/module-list.nix                 |     1 +
 nixos/modules/services/web-apps/outline.nix   |   777 +
 pkgs/servers/web-apps/outline/default.nix     |    87 +
 .../web-apps/outline/sequelize-command.patch  |    15 +
 pkgs/servers/web-apps/outline/yarn.lock       | 15728 ++++++++++++++
 pkgs/servers/web-apps/outline/yarn.nix        | 16909 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     2 +
 9 files changed, 33528 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/outline.nix
 create mode 100644 pkgs/servers/web-apps/outline/default.nix
 create mode 100644 pkgs/servers/web-apps/outline/sequelize-command.patch
 create mode 100644 pkgs/servers/web-apps/outline/yarn.lock
 create mode 100644 pkgs/servers/web-apps/outline/yarn.nix

[nixlore: this patch is 1502691 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
diff --git a/pkgs/servers/web-apps/outline/sequelize-command.patch b/pkgs/servers/web-apps/outline/sequelize-command.patch
diff --git a/pkgs/servers/web-apps/outline/yarn.lock b/pkgs/servers/web-apps/outline/yarn.lock
diff --git a/pkgs/servers/web-apps/outline/yarn.nix b/pkgs/servers/web-apps/outline/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9898e975af5a0ccb6604553a7b22d5f0db2b9033.patch
