From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoprism: init at 2020-09-21
Date: Mon, 28 Sep 2020 16:15:16 +0000
Message-ID: <99016.patch.72a1547b4a91@nixpkgs.nixlore.dev>
In-Reply-To: <99016@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016/commits/72a1547b4a91f3fdc7d28b6f57bd501bf6bbd659
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/photoprism/default.nix  |   127 +
 .../photoprism/generate-dependencies.sh       |     8 +
 .../web-apps/photoprism/node-composition.nix  |    17 +
 pkgs/servers/web-apps/photoprism/node-env.nix |   564 +
 .../web-apps/photoprism/node-packages.nix     | 14798 ++++++++++++++++
 pkgs/servers/web-apps/photoprism/package.json |   141 +
 pkgs/top-level/all-packages.nix               |     2 +
 7 files changed, 15657 insertions(+)
 create mode 100644 pkgs/servers/web-apps/photoprism/default.nix
 create mode 100755 pkgs/servers/web-apps/photoprism/generate-dependencies.sh
 create mode 100644 pkgs/servers/web-apps/photoprism/node-composition.nix
 create mode 100644 pkgs/servers/web-apps/photoprism/node-env.nix
 create mode 100644 pkgs/servers/web-apps/photoprism/node-packages.nix
 create mode 100644 pkgs/servers/web-apps/photoprism/package.json

[nixlore: this patch is 601345 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
diff --git a/pkgs/servers/web-apps/photoprism/generate-dependencies.sh b/pkgs/servers/web-apps/photoprism/generate-dependencies.sh
diff --git a/pkgs/servers/web-apps/photoprism/node-composition.nix b/pkgs/servers/web-apps/photoprism/node-composition.nix
diff --git a/pkgs/servers/web-apps/photoprism/node-env.nix b/pkgs/servers/web-apps/photoprism/node-env.nix
diff --git a/pkgs/servers/web-apps/photoprism/node-packages.nix b/pkgs/servers/web-apps/photoprism/node-packages.nix
diff --git a/pkgs/servers/web-apps/photoprism/package.json b/pkgs/servers/web-apps/photoprism/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/72a1547b4a91f3fdc7d28b6f57bd501bf6bbd659.patch
