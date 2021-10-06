From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] hedgedoc: use fetchYarnDeps, add update script
Date: Wed, 06 Oct 2021 02:57:49 +0000
Message-ID: <140701.patch.e2b3b9562a1a@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701/commits/e2b3b9562a1ab93600258e1a05d10db41db487dd
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/hedgedoc/default.nix |    17 +-
 pkgs/servers/web-apps/hedgedoc/pin.json    |     5 +
 pkgs/servers/web-apps/hedgedoc/update.sh   |    32 +
 pkgs/servers/web-apps/hedgedoc/yarn.nix    | 12589 -------------------
 4 files changed, 50 insertions(+), 12593 deletions(-)
 create mode 100644 pkgs/servers/web-apps/hedgedoc/pin.json
 create mode 100755 pkgs/servers/web-apps/hedgedoc/update.sh
 delete mode 100644 pkgs/servers/web-apps/hedgedoc/yarn.nix

[nixlore: this patch is 496258 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
diff --git a/pkgs/servers/web-apps/hedgedoc/pin.json b/pkgs/servers/web-apps/hedgedoc/pin.json
diff --git a/pkgs/servers/web-apps/hedgedoc/update.sh b/pkgs/servers/web-apps/hedgedoc/update.sh
diff --git a/pkgs/servers/web-apps/hedgedoc/yarn.nix b/pkgs/servers/web-apps/hedgedoc/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e2b3b9562a1ab93600258e1a05d10db41db487dd.patch
