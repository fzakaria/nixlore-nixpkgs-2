From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntfy-sh: build and package web UI and docs
Date: Mon, 03 Oct 2022 15:22:39 +0000
Message-ID: <194238.patch.21b5ba552e7a@nixpkgs.nixlore.dev>
In-Reply-To: <194238@nixpkgs.nixlore.dev>
References: <194238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194238/commits/21b5ba552e7aed93b542b8eefc07637144a58a54
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #188695
---
 pkgs/tools/misc/ntfy-sh/default.nix           |    24 +-
 .../misc/ntfy-sh/generate-dependencies.sh     |    11 +
 pkgs/tools/misc/ntfy-sh/node-composition.nix  |    17 +
 pkgs/tools/misc/ntfy-sh/node-packages.nix     | 12660 ++++++++++++++++
 pkgs/tools/misc/ntfy-sh/package.json          |    43 +
 pkgs/tools/misc/ntfy-sh/update.sh             |    24 +
 6 files changed, 12777 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/tools/misc/ntfy-sh/generate-dependencies.sh
 create mode 100644 pkgs/tools/misc/ntfy-sh/node-composition.nix
 create mode 100644 pkgs/tools/misc/ntfy-sh/node-packages.nix
 create mode 100644 pkgs/tools/misc/ntfy-sh/package.json
 create mode 100755 pkgs/tools/misc/ntfy-sh/update.sh

[nixlore: this patch is 530710 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
diff --git a/pkgs/tools/misc/ntfy-sh/generate-dependencies.sh b/pkgs/tools/misc/ntfy-sh/generate-dependencies.sh
diff --git a/pkgs/tools/misc/ntfy-sh/node-composition.nix b/pkgs/tools/misc/ntfy-sh/node-composition.nix
diff --git a/pkgs/tools/misc/ntfy-sh/node-packages.nix b/pkgs/tools/misc/ntfy-sh/node-packages.nix
diff --git a/pkgs/tools/misc/ntfy-sh/package.json b/pkgs/tools/misc/ntfy-sh/package.json
diff --git a/pkgs/tools/misc/ntfy-sh/update.sh b/pkgs/tools/misc/ntfy-sh/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/21b5ba552e7aed93b542b8eefc07637144a58a54.patch
