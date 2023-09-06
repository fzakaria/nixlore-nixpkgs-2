From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synapse-admin: use fetchYarnDeps
Date: Wed, 06 Sep 2023 04:41:18 +0000
Message-ID: <253574.patch.dd885254582d@nixpkgs.nixlore.dev>
In-Reply-To: <253574@nixpkgs.nixlore.dev>
References: <253574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253574/commits/dd885254582d876e3b37ad1cd64712fe4bc3d60d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/synapse-admin/default.nix |     7 +-
 pkgs/tools/admin/synapse-admin/yarn.nix    | 11597 -------------------
 2 files changed, 6 insertions(+), 11598 deletions(-)
 delete mode 100644 pkgs/tools/admin/synapse-admin/yarn.nix

[nixlore: this patch is 550497 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/synapse-admin/default.nix b/pkgs/tools/admin/synapse-admin/default.nix
diff --git a/pkgs/tools/admin/synapse-admin/yarn.nix b/pkgs/tools/admin/synapse-admin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dd885254582d876e3b37ad1cd64712fe4bc3d60d.patch
