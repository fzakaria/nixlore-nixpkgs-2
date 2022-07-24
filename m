From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hedgedoc: refactor to fix editor crashing, replace inactive maintainer with myself
Date: Sun, 24 Jul 2022 00:42:22 +0000
Message-ID: <182643.patch.1653d2e3e20e@nixpkgs.nixlore.dev>
In-Reply-To: <182643@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643/commits/1653d2e3e20ee32dfb0888192806f54c93b3b187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/hedgedoc/default.nix |    76 +-
 pkgs/servers/web-apps/hedgedoc/pin.json    |     5 -
 pkgs/servers/web-apps/hedgedoc/update.sh   |    18 +-
 pkgs/servers/web-apps/hedgedoc/yarn.lock   | 11752 -------------------
 4 files changed, 25 insertions(+), 11826 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/hedgedoc/pin.json
 delete mode 100644 pkgs/servers/web-apps/hedgedoc/yarn.lock

[nixlore: this patch is 549384 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/pin.json b/pkgs/servers/web-apps/hedgedoc/pin.json
diff --git a/pkgs/servers/web-apps/hedgedoc/update.sh b/pkgs/servers/web-apps/hedgedoc/update.sh
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.lock b/pkgs/servers/web-apps/hedgedoc/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/1653d2e3e20ee32dfb0888192806f54c93b3b187.patch
