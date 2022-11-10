From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 04:10:50 +0000
Message-ID: <200475.patch.f4aabbc2631a@nixpkgs.nixlore.dev>
In-Reply-To: <200475@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475/commits/f4aabbc2631adab437924a9e96f28aaa23533527
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/node-composition.nix |    17 -
 pkgs/servers/jellyfin/node-deps.nix        | 14319 -------------------
 pkgs/servers/jellyfin/web-update.sh        |    29 -
 pkgs/servers/jellyfin/web.nix              |    41 +-
 4 files changed, 8 insertions(+), 14398 deletions(-)
 delete mode 100644 pkgs/servers/jellyfin/node-composition.nix
 delete mode 100644 pkgs/servers/jellyfin/node-deps.nix
 delete mode 100755 pkgs/servers/jellyfin/web-update.sh

[nixlore: this patch is 573880 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/jellyfin/node-composition.nix b/pkgs/servers/jellyfin/node-composition.nix
diff --git a/pkgs/servers/jellyfin/node-deps.nix b/pkgs/servers/jellyfin/node-deps.nix
diff --git a/pkgs/servers/jellyfin/web-update.sh b/pkgs/servers/jellyfin/web-update.sh
diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f4aabbc2631adab437924a9e96f28aaa23533527.patch
