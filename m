From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] hedgedoc: refactor to fix editor crashing, replace inactive maintainer with myself
Date: Mon, 31 Oct 2022 18:00:19 +0000
Message-ID: <198814.patch.92c9d6a02c1c@nixpkgs.nixlore.dev>
In-Reply-To: <198814@nixpkgs.nixlore.dev>
References: <198814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198814/commits/92c9d6a02c1c1472e665f6fd3f07bf5e6676fffb
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1653d2e3e20ee32dfb0888192806f54c93b3b187)
---
 pkgs/servers/web-apps/hedgedoc/default.nix |    76 +-
 pkgs/servers/web-apps/hedgedoc/pin.json    |     5 -
 pkgs/servers/web-apps/hedgedoc/update.sh   |    18 +-
 pkgs/servers/web-apps/hedgedoc/yarn.lock   | 11752 -------------------
 4 files changed, 25 insertions(+), 11826 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/hedgedoc/pin.json
 delete mode 100644 pkgs/servers/web-apps/hedgedoc/yarn.lock

[nixlore: this patch is 549458 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/pin.json b/pkgs/servers/web-apps/hedgedoc/pin.json
diff --git a/pkgs/servers/web-apps/hedgedoc/update.sh b/pkgs/servers/web-apps/hedgedoc/update.sh
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.lock b/pkgs/servers/web-apps/hedgedoc/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/92c9d6a02c1c1472e665f6fd3f07bf5e6676fffb.patch
