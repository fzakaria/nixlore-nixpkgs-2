From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: use fetchYarnDeps
Date: Wed, 06 Sep 2023 20:19:24 +0000
Message-ID: <253703.patch.ce4f2d1cbe7d@nixpkgs.nixlore.dev>
In-Reply-To: <253703@nixpkgs.nixlore.dev>
References: <253703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253703/commits/ce4f2d1cbe7d426de18ecc8607b7217a5796d911
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix |   10 +-
 pkgs/applications/editors/rstudio/yarn.lock   | 4200 --------------
 .../applications/editors/rstudio/yarndeps.nix | 4829 -----------------
 3 files changed, 7 insertions(+), 9032 deletions(-)
 delete mode 100644 pkgs/applications/editors/rstudio/yarn.lock
 delete mode 100644 pkgs/applications/editors/rstudio/yarndeps.nix

[nixlore: this patch is 382563 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
diff --git a/pkgs/applications/editors/rstudio/yarn.lock b/pkgs/applications/editors/rstudio/yarn.lock
diff --git a/pkgs/applications/editors/rstudio/yarndeps.nix b/pkgs/applications/editors/rstudio/yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ce4f2d1cbe7d426de18ecc8607b7217a5796d911.patch
