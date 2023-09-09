From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meshcentral: use fetchYarnDeps
Date: Sat, 09 Sep 2023 22:55:59 +0000
Message-ID: <254304.patch.b11afc4cbd7c@nixpkgs.nixlore.dev>
In-Reply-To: <254304@nixpkgs.nixlore.dev>
References: <254304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254304/commits/b11afc4cbd7cfd9a408972cbec609be443982b98
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/meshcentral/default.nix |    14 +-
 pkgs/tools/admin/meshcentral/update.sh   |     8 +-
 pkgs/tools/admin/meshcentral/yarn.nix    | 11381 ---------------------
 3 files changed, 18 insertions(+), 11385 deletions(-)
 delete mode 100644 pkgs/tools/admin/meshcentral/yarn.nix

[nixlore: this patch is 513112 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
diff --git a/pkgs/tools/admin/meshcentral/update.sh b/pkgs/tools/admin/meshcentral/update.sh
diff --git a/pkgs/tools/admin/meshcentral/yarn.nix b/pkgs/tools/admin/meshcentral/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b11afc4cbd7cfd9a408972cbec609be443982b98.patch
