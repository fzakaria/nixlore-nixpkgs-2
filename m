From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "meshcentral: use fetchYarnDeps"
Date: Thu, 07 Sep 2023 09:19:58 +0000
Message-ID: <253825.patch.30cdffb568eb@nixpkgs.nixlore.dev>
In-Reply-To: <253825@nixpkgs.nixlore.dev>
References: <253825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253825/commits/30cdffb568eb581a80a911e129e6e05ec0fa00c2
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f5abc06ccc382ccadb4a6e8a41dcf187159566d8, which
breaks the update script.

@wegank, please do not merge substantive changes to packages without
giving maintainers time to respond.
---
 pkgs/tools/admin/meshcentral/default.nix |    14 +-
 pkgs/tools/admin/meshcentral/yarn.nix    | 11381 +++++++++++++++++++++
 2 files changed, 11383 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/tools/admin/meshcentral/yarn.nix

[nixlore: this patch is 512175 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
diff --git a/pkgs/tools/admin/meshcentral/yarn.nix b/pkgs/tools/admin/meshcentral/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/30cdffb568eb581a80a911e129e6e05ec0fa00c2.patch
