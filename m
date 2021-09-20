From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plausible: do not use generated yarn.nix
Date: Mon, 20 Sep 2021 05:38:10 +0000
Message-ID: <138603.patch.c792ccbd83d0@nixpkgs.nixlore.dev>
In-Reply-To: <138603@nixpkgs.nixlore.dev>
References: <138603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138603/commits/c792ccbd83d0e12c0d914da480cee9e736d031eb
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix |    1 -
 pkgs/servers/web-apps/plausible/yarn.nix    | 8278 -------------------
 2 files changed, 8279 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/plausible/yarn.nix

[nixlore: this patch is 334607 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c792ccbd83d0e12c0d914da480cee9e736d031eb.patch
