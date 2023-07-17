From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: 2.5.0 -> 2.6.2
Date: Mon, 17 Jul 2023 20:37:36 +0000
Message-ID: <244047.patch.467f6548bf02@nixpkgs.nixlore.dev>
In-Reply-To: <244047@nixpkgs.nixlore.dev>
References: <244047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244047/commits/467f6548bf02c59a7fe854f3e5683587fd59c758
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ntfy-sh/default.nix           |    41 +-
 .../misc/ntfy-sh/generate-dependencies.sh     |    11 -
 pkgs/tools/misc/ntfy-sh/node-composition.nix  |    17 -
 pkgs/tools/misc/ntfy-sh/node-packages.nix     | 15694 ----------------
 pkgs/tools/misc/ntfy-sh/package.json          |    44 -
 pkgs/tools/misc/ntfy-sh/update.sh             |    30 +-
 6 files changed, 38 insertions(+), 15799 deletions(-)
 delete mode 100755 pkgs/tools/misc/ntfy-sh/generate-dependencies.sh
 delete mode 100644 pkgs/tools/misc/ntfy-sh/node-composition.nix
 delete mode 100644 pkgs/tools/misc/ntfy-sh/node-packages.nix
 delete mode 100644 pkgs/tools/misc/ntfy-sh/package.json

[nixlore: this patch is 648471 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
diff --git a/pkgs/tools/misc/ntfy-sh/generate-dependencies.sh b/pkgs/tools/misc/ntfy-sh/generate-dependencies.sh
diff --git a/pkgs/tools/misc/ntfy-sh/node-composition.nix b/pkgs/tools/misc/ntfy-sh/node-composition.nix
diff --git a/pkgs/tools/misc/ntfy-sh/node-packages.nix b/pkgs/tools/misc/ntfy-sh/node-packages.nix
diff --git a/pkgs/tools/misc/ntfy-sh/package.json b/pkgs/tools/misc/ntfy-sh/package.json
diff --git a/pkgs/tools/misc/ntfy-sh/update.sh b/pkgs/tools/misc/ntfy-sh/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/467f6548bf02c59a7fe854f3e5683587fd59c758.patch
