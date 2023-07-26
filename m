From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] outline: 0.69.2 -> 0.70.2
Date: Wed, 26 Jul 2023 10:29:18 +0000
Message-ID: <245515.patch.82a8912467cf@nixpkgs.nixlore.dev>
In-Reply-To: <245515@nixpkgs.nixlore.dev>
References: <245515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245515/commits/82a8912467cf43b2a1092b6f599202a6676c3c6f
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b926effb7684c54b85362e38d773393e165bba78)
---
 nixos/modules/services/web-apps/outline.nix   |   57 +-
 pkgs/servers/web-apps/outline/default.nix     |   17 +-
 .../web-apps/outline/sequelize-command.patch  |   22 -
 pkgs/servers/web-apps/outline/yarn.lock       | 2233 ++++++++---------
 pkgs/servers/web-apps/outline/yarn.nix        | 1864 +++++++-------
 5 files changed, 1982 insertions(+), 2211 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/outline/sequelize-command.patch

[nixlore: this patch is 353915 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
diff --git a/pkgs/servers/web-apps/outline/sequelize-command.patch b/pkgs/servers/web-apps/outline/sequelize-command.patch
diff --git a/pkgs/servers/web-apps/outline/yarn.lock b/pkgs/servers/web-apps/outline/yarn.lock
diff --git a/pkgs/servers/web-apps/outline/yarn.nix b/pkgs/servers/web-apps/outline/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/82a8912467cf43b2a1092b6f599202a6676c3c6f.patch
