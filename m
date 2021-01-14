From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] codimd: 1.6.0 -> 1.7.0, rename to hedgedoc
Date: Thu, 14 Jan 2021 06:42:55 +0000
Message-ID: <109340.patch.c23d81c1862c@nixpkgs.nixlore.dev>
In-Reply-To: <109340@nixpkgs.nixlore.dev>
References: <109340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109340/commits/c23d81c1862ca7b83d1952d25b0185a5a211f014
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CodiMD was renamed to HedgeDoc and is now built with nodejs-14_x.

https://github.com/hedgedoc/hedgedoc/releases/tag/1.7.0
(cherry picked from commit e19995e43bceff4a2108a59fc8fb51bb371d1a5c)
---
 pkgs/servers/web-apps/codimd/default.nix    |    75 -
 pkgs/servers/web-apps/codimd/package.json   |   208 -
 pkgs/servers/web-apps/codimd/yarn.lock      | 10729 ---------------
 pkgs/servers/web-apps/codimd/yarn.nix       | 11885 ----------------
 pkgs/servers/web-apps/hedgedoc/default.nix  |    71 +
 pkgs/servers/web-apps/hedgedoc/package.json |   209 +
 pkgs/servers/web-apps/hedgedoc/yarn.lock    | 11819 ++++++++++++++++
 pkgs/servers/web-apps/hedgedoc/yarn.nix     | 12933 ++++++++++++++++++
 pkgs/top-level/aliases.nix                  |     1 +
 pkgs/top-level/all-packages.nix             |     4 +-
 10 files changed, 25034 insertions(+), 22900 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/codimd/default.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/package.json
 delete mode 100644 pkgs/servers/web-apps/codimd/yarn.lock
 delete mode 100644 pkgs/servers/web-apps/codimd/yarn.nix
 create mode 100644 pkgs/servers/web-apps/hedgedoc/default.nix
 create mode 100644 pkgs/servers/web-apps/hedgedoc/package.json
 create mode 100644 pkgs/servers/web-apps/hedgedoc/yarn.lock
 create mode 100644 pkgs/servers/web-apps/hedgedoc/yarn.nix

[nixlore: this patch is 1945148 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/codimd/default.nix b/pkgs/servers/web-apps/codimd/default.nix
diff --git a/pkgs/servers/web-apps/codimd/package.json b/pkgs/servers/web-apps/codimd/package.json
diff --git a/pkgs/servers/web-apps/codimd/yarn.lock b/pkgs/servers/web-apps/codimd/yarn.lock
diff --git a/pkgs/servers/web-apps/codimd/yarn.nix b/pkgs/servers/web-apps/codimd/yarn.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/package.json b/pkgs/servers/web-apps/hedgedoc/package.json
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.lock b/pkgs/servers/web-apps/hedgedoc/yarn.lock
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.nix b/pkgs/servers/web-apps/hedgedoc/yarn.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c23d81c1862ca7b83d1952d25b0185a5a211f014.patch
