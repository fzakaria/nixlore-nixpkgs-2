From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] hedgedoc: use new possibility to have patches for yarn.lock
Date: Sun, 07 Nov 2021 19:58:18 +0000
Message-ID: <145004.patch.40795b11ee2c@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004/commits/40795b11ee2cfd91d804a22819cbbc5cee80f25c
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/hedgedoc/default.nix    |    22 +-
 .../web-apps/hedgedoc/lockfile-fix.diff       |    16 +
 pkgs/servers/web-apps/hedgedoc/pin.json       |     2 +-
 pkgs/servers/web-apps/hedgedoc/update.sh      |     3 +-
 pkgs/servers/web-apps/hedgedoc/yarn.lock      | 11615 ----------------
 5 files changed, 26 insertions(+), 11632 deletions(-)
 create mode 100644 pkgs/servers/web-apps/hedgedoc/lockfile-fix.diff
 delete mode 100644 pkgs/servers/web-apps/hedgedoc/yarn.lock

[nixlore: this patch is 514466 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/lockfile-fix.diff b/pkgs/servers/web-apps/hedgedoc/lockfile-fix.diff
diff --git a/pkgs/servers/web-apps/hedgedoc/pin.json b/pkgs/servers/web-apps/hedgedoc/pin.json
diff --git a/pkgs/servers/web-apps/hedgedoc/update.sh b/pkgs/servers/web-apps/hedgedoc/update.sh
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.lock b/pkgs/servers/web-apps/hedgedoc/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/40795b11ee2cfd91d804a22819cbbc5cee80f25c.patch
