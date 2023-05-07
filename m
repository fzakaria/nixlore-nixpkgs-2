From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-web: use buildNpmPackage
Date: Sun, 07 May 2023 09:00:28 +0000
Message-ID: <230474.patch.8708d52e31df@nixpkgs.nixlore.dev>
In-Reply-To: <230474@nixpkgs.nixlore.dev>
References: <230474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230474/commits/8708d52e31dfc06c3690842241bb7ff1c99be5e5
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/node-composition.nix |    17 -
 pkgs/servers/jellyfin/node-deps.nix        | 14319 -------------------
 pkgs/servers/jellyfin/web-update.sh        |    29 -
 pkgs/servers/jellyfin/web.nix              |    41 +-
 4 files changed, 7 insertions(+), 14399 deletions(-)
 delete mode 100644 pkgs/servers/jellyfin/node-composition.nix
 delete mode 100644 pkgs/servers/jellyfin/node-deps.nix
 delete mode 100755 pkgs/servers/jellyfin/web-update.sh

[nixlore: this patch is 573844 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/jellyfin/node-composition.nix b/pkgs/servers/jellyfin/node-composition.nix
diff --git a/pkgs/servers/jellyfin/node-deps.nix b/pkgs/servers/jellyfin/node-deps.nix
diff --git a/pkgs/servers/jellyfin/web-update.sh b/pkgs/servers/jellyfin/web-update.sh
diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8708d52e31dfc06c3690842241bb7ff1c99be5e5.patch
