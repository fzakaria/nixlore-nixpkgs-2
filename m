From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] karma: use buildNpmPackage
Date: Fri, 28 Jul 2023 20:55:56 +0000
Message-ID: <245953.patch.b0e1416a6b7f@nixpkgs.nixlore.dev>
In-Reply-To: <245953@nixpkgs.nixlore.dev>
References: <245953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245953/commits/b0e1416a6b7fff4e3c4c837d1d7b0cf4910e63e3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/karma/default.nix     |    56 +-
 .../monitoring/karma/generate-dependencies.sh |    30 -
 .../monitoring/karma/node-composition.nix     |    17 -
 pkgs/servers/monitoring/karma/node-env.nix    |   686 -
 .../monitoring/karma/node-packages.nix        | 21059 ----------------
 pkgs/servers/monitoring/karma/package.json    |   138 -
 6 files changed, 19 insertions(+), 21967 deletions(-)
 delete mode 100755 pkgs/servers/monitoring/karma/generate-dependencies.sh
 delete mode 100644 pkgs/servers/monitoring/karma/node-composition.nix
 delete mode 100644 pkgs/servers/monitoring/karma/node-env.nix
 delete mode 100644 pkgs/servers/monitoring/karma/node-packages.nix
 delete mode 100644 pkgs/servers/monitoring/karma/package.json

[nixlore: this patch is 889592 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
diff --git a/pkgs/servers/monitoring/karma/generate-dependencies.sh b/pkgs/servers/monitoring/karma/generate-dependencies.sh
diff --git a/pkgs/servers/monitoring/karma/node-composition.nix b/pkgs/servers/monitoring/karma/node-composition.nix
diff --git a/pkgs/servers/monitoring/karma/node-env.nix b/pkgs/servers/monitoring/karma/node-env.nix
diff --git a/pkgs/servers/monitoring/karma/node-packages.nix b/pkgs/servers/monitoring/karma/node-packages.nix
diff --git a/pkgs/servers/monitoring/karma/package.json b/pkgs/servers/monitoring/karma/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b0e1416a6b7fff4e3c4c837d1d7b0cf4910e63e3.patch
