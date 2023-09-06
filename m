From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-airflow: use fetchYarnDeps
Date: Wed, 06 Sep 2023 03:36:21 +0000
Message-ID: <253571.patch.a75694493b50@nixpkgs.nixlore.dev>
In-Reply-To: <253571@nixpkgs.nixlore.dev>
References: <253571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253571/commits/a75694493b5095c2a159fcea1cd50559a0513b3c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/apache-airflow/python-package.nix |    10 +-
 pkgs/servers/apache-airflow/yarn.lock         | 11878 ---------------
 pkgs/servers/apache-airflow/yarn.nix          | 12349 ----------------
 3 files changed, 7 insertions(+), 24230 deletions(-)
 delete mode 100644 pkgs/servers/apache-airflow/yarn.lock
 delete mode 100644 pkgs/servers/apache-airflow/yarn.nix

[nixlore: this patch is 1135835 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/apache-airflow/python-package.nix b/pkgs/servers/apache-airflow/python-package.nix
diff --git a/pkgs/servers/apache-airflow/yarn.lock b/pkgs/servers/apache-airflow/yarn.lock
diff --git a/pkgs/servers/apache-airflow/yarn.nix b/pkgs/servers/apache-airflow/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a75694493b5095c2a159fcea1cd50559a0513b3c.patch
