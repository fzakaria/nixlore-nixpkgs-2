From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshcentral: use fetchYarnDeps
Date: Wed, 06 Sep 2023 05:05:25 +0000
Message-ID: <253577.patch.f5abc06ccc38@nixpkgs.nixlore.dev>
In-Reply-To: <253577@nixpkgs.nixlore.dev>
References: <253577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253577/commits/f5abc06ccc382ccadb4a6e8a41dcf187159566d8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/meshcentral/default.nix |    14 +-
 pkgs/tools/admin/meshcentral/yarn.nix    | 11381 ---------------------
 2 files changed, 12 insertions(+), 11383 deletions(-)
 delete mode 100644 pkgs/tools/admin/meshcentral/yarn.nix

[nixlore: this patch is 511979 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
diff --git a/pkgs/tools/admin/meshcentral/yarn.nix b/pkgs/tools/admin/meshcentral/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f5abc06ccc382ccadb4a6e8a41dcf187159566d8.patch
