From: =?utf-8?q?Yannik_R=C3=B6del?= <hey@yannik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 0.68.1 -> 0.69.0
Date: Tue, 25 Apr 2023 07:51:11 +0000
Message-ID: <228101.patch.533b5e131b07@nixpkgs.nixlore.dev>
In-Reply-To: <228101@nixpkgs.nixlore.dev>
References: <228101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228101/commits/533b5e131b079b8336c655e655b0f48ba25259e5
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/outline.nix   |     1 -
 pkgs/servers/web-apps/outline/default.nix     |     8 +-
 .../web-apps/outline/sequelize-command.patch  |    31 +-
 pkgs/servers/web-apps/outline/yarn.lock       | 16430 ----------------
 pkgs/servers/web-apps/outline/yarn.nix        |  6278 ++----
 5 files changed, 1842 insertions(+), 20906 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/outline/yarn.lock

[nixlore: this patch is 1233134 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
diff --git a/pkgs/servers/web-apps/outline/sequelize-command.patch b/pkgs/servers/web-apps/outline/sequelize-command.patch
diff --git a/pkgs/servers/web-apps/outline/yarn.lock b/pkgs/servers/web-apps/outline/yarn.lock
diff --git a/pkgs/servers/web-apps/outline/yarn.nix b/pkgs/servers/web-apps/outline/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/533b5e131b079b8336c655e655b0f48ba25259e5.patch
