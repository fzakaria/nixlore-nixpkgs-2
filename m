From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flarum, nixos/flarum: init at 0.1.0-beta.13
Date: Mon, 31 Aug 2020 20:10:21 +0000
Message-ID: <96869.patch.9e4055d367a7@nixpkgs.nixlore.dev>
In-Reply-To: <96869@nixpkgs.nixlore.dev>
References: <96869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96869/commits/9e4055d367a768c5ccd9bb6404ebbae6922efd2e
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |    1 +
 nixos/modules/services/web-apps/flarum.nix    |  208 +
 pkgs/servers/web-apps/flarum/default.nix      |   15 +
 .../flarum/dependencies/composer-env.nix      |  238 +
 .../web-apps/flarum/dependencies/default.nix  |   13 +
 .../flarum/dependencies/php-packages.nix      | 1240 +++
 .../flarum/dependencies/src/composer.json     |   69 +
 .../flarum/dependencies/src/composer.lock     | 7460 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 9 files changed, 9246 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/flarum.nix
 create mode 100644 pkgs/servers/web-apps/flarum/default.nix
 create mode 100644 pkgs/servers/web-apps/flarum/dependencies/composer-env.nix
 create mode 100644 pkgs/servers/web-apps/flarum/dependencies/default.nix
 create mode 100644 pkgs/servers/web-apps/flarum/dependencies/php-packages.nix
 create mode 100644 pkgs/servers/web-apps/flarum/dependencies/src/composer.json
 create mode 100644 pkgs/servers/web-apps/flarum/dependencies/src/composer.lock

[nixlore: this patch is 346783 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
diff --git a/pkgs/servers/web-apps/flarum/default.nix b/pkgs/servers/web-apps/flarum/default.nix
diff --git a/pkgs/servers/web-apps/flarum/dependencies/composer-env.nix b/pkgs/servers/web-apps/flarum/dependencies/composer-env.nix
diff --git a/pkgs/servers/web-apps/flarum/dependencies/default.nix b/pkgs/servers/web-apps/flarum/dependencies/default.nix
diff --git a/pkgs/servers/web-apps/flarum/dependencies/php-packages.nix b/pkgs/servers/web-apps/flarum/dependencies/php-packages.nix
diff --git a/pkgs/servers/web-apps/flarum/dependencies/src/composer.json b/pkgs/servers/web-apps/flarum/dependencies/src/composer.json
diff --git a/pkgs/servers/web-apps/flarum/dependencies/src/composer.lock b/pkgs/servers/web-apps/flarum/dependencies/src/composer.lock
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9e4055d367a768c5ccd9bb6404ebbae6922efd2e.patch
