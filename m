From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plausible: 1.5.1 -> 2.0.0
Date: Wed, 06 Sep 2023 19:05:52 +0000
Message-ID: <253687.patch.c4244c7aa3e3@nixpkgs.nixlore.dev>
In-Reply-To: <253687@nixpkgs.nixlore.dev>
References: <253687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253687/commits/c4244c7aa3e37a1aa2837566260a14737f277663
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/plausible/analytics/blob/v2.0.0/CHANGELOG.md

Co-authored-by: Kirill Radzikhovskyy <kirillrdy@gmail.com>
---
 nixos/modules/services/web-apps/plausible.nix |    5 +-
 pkgs/servers/web-apps/plausible/default.nix   |   45 +-
 pkgs/servers/web-apps/plausible/package.json  |   72 -
 pkgs/servers/web-apps/plausible/yarn.lock     | 5766 ---------------
 pkgs/servers/web-apps/plausible/yarn.nix      | 6245 -----------------
 5 files changed, 20 insertions(+), 12113 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/plausible/package.json
 delete mode 100644 pkgs/servers/web-apps/plausible/yarn.lock
 delete mode 100644 pkgs/servers/web-apps/plausible/yarn.nix

[nixlore: this patch is 586980 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
diff --git a/pkgs/servers/web-apps/plausible/package.json b/pkgs/servers/web-apps/plausible/package.json
diff --git a/pkgs/servers/web-apps/plausible/yarn.lock b/pkgs/servers/web-apps/plausible/yarn.lock
diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c4244c7aa3e37a1aa2837566260a14737f277663.patch
