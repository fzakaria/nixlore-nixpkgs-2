From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fx-cast-bridge: adopt buildNpmPackage
Date: Wed, 26 Jul 2023 16:45:18 +0000
Message-ID: <245562.patch.1a357a921e2e@nixpkgs.nixlore.dev>
In-Reply-To: <245562@nixpkgs.nixlore.dev>
References: <245562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245562/commits/1a357a921e2ee77fa329bd5ee0a5296991e62811
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fx-cast-bridge/default.nix |   55 +
 pkgs/tools/misc/fx_cast/default.nix        |   66 -
 pkgs/tools/misc/fx_cast/node-env.nix       |  686 ----
 pkgs/tools/misc/fx_cast/node-packages.nix  | 2043 ----------
 pkgs/tools/misc/fx_cast/package-lock.json  | 3950 --------------------
 pkgs/tools/misc/fx_cast/package.json       |   37 -
 pkgs/top-level/all-packages.nix            |    2 +-
 7 files changed, 56 insertions(+), 6783 deletions(-)
 create mode 100644 pkgs/tools/misc/fx-cast-bridge/default.nix
 delete mode 100644 pkgs/tools/misc/fx_cast/default.nix
 delete mode 100644 pkgs/tools/misc/fx_cast/node-env.nix
 delete mode 100644 pkgs/tools/misc/fx_cast/node-packages.nix
 delete mode 100644 pkgs/tools/misc/fx_cast/package-lock.json
 delete mode 100644 pkgs/tools/misc/fx_cast/package.json

[nixlore: this patch is 285564 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/misc/fx-cast-bridge/default.nix b/pkgs/tools/misc/fx-cast-bridge/default.nix
diff --git a/pkgs/tools/misc/fx_cast/default.nix b/pkgs/tools/misc/fx_cast/default.nix
diff --git a/pkgs/tools/misc/fx_cast/node-env.nix b/pkgs/tools/misc/fx_cast/node-env.nix
diff --git a/pkgs/tools/misc/fx_cast/node-packages.nix b/pkgs/tools/misc/fx_cast/node-packages.nix
diff --git a/pkgs/tools/misc/fx_cast/package-lock.json b/pkgs/tools/misc/fx_cast/package-lock.json
diff --git a/pkgs/tools/misc/fx_cast/package.json b/pkgs/tools/misc/fx_cast/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1a357a921e2ee77fa329bd5ee0a5296991e62811.patch
