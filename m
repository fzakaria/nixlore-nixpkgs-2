From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zammad: use fetchYarnDeps
Date: Wed, 06 Sep 2023 05:03:38 +0000
Message-ID: <253576.patch.622fe95a9efa@nixpkgs.nixlore.dev>
In-Reply-To: <253576@nixpkgs.nixlore.dev>
References: <253576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253576/commits/622fe95a9efaabba58dbfa9f3a45698530643cd5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/misc/zammad/default.nix        |     8 +-
 .../networking/misc/zammad/yarn.lock          | 10810 ---------------
 .../networking/misc/zammad/yarn.nix           | 11446 ----------------
 3 files changed, 6 insertions(+), 22258 deletions(-)
 delete mode 100644 pkgs/applications/networking/misc/zammad/yarn.lock
 delete mode 100644 pkgs/applications/networking/misc/zammad/yarn.nix

[nixlore: this patch is 1050925 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
diff --git a/pkgs/applications/networking/misc/zammad/yarn.lock b/pkgs/applications/networking/misc/zammad/yarn.lock
diff --git a/pkgs/applications/networking/misc/zammad/yarn.nix b/pkgs/applications/networking/misc/zammad/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/622fe95a9efaabba58dbfa9f3a45698530643cd5.patch
