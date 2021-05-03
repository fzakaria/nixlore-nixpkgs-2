From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc: 1.7.2 -> 1.8.0
Date: Mon, 03 May 2021 22:59:58 +0000
Message-ID: <121634.patch.0a27a76b2733@nixpkgs.nixlore.dev>
In-Reply-To: <121634@nixpkgs.nixlore.dev>
References: <121634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121634/commits/0a27a76b2733ab10a9a97507418289dc839e2073
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hedgedoc/hedgedoc/releases/tag/1.8.0

includes fixes for CVE-2021-21306 and CVE-2021-29474
---
 pkgs/servers/web-apps/hedgedoc/default.nix  |    6 +-
 pkgs/servers/web-apps/hedgedoc/package.json |  111 +-
 pkgs/servers/web-apps/hedgedoc/yarn.lock    | 4290 +++++++++----------
 pkgs/servers/web-apps/hedgedoc/yarn.nix     | 3860 ++++++++---------
 4 files changed, 3798 insertions(+), 4469 deletions(-)

[nixlore: this patch is 597096 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/package.json b/pkgs/servers/web-apps/hedgedoc/package.json
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.lock b/pkgs/servers/web-apps/hedgedoc/yarn.lock
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.nix b/pkgs/servers/web-apps/hedgedoc/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0a27a76b2733ab10a9a97507418289dc839e2073.patch
