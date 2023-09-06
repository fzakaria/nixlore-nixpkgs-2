From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuro: use fetchYarnDeps
Date: Wed, 06 Sep 2023 17:57:08 +0000
Message-ID: <253674.patch.26f44f7d2e68@nixpkgs.nixlore.dev>
In-Reply-To: <253674@nixpkgs.nixlore.dev>
References: <253674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253674/commits/26f44f7d2e683758a44636e81de9dedbd868ad6a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kuro/default.nix |    8 +-
 pkgs/applications/misc/kuro/yarn.lock   | 5757 --------------------
 pkgs/applications/misc/kuro/yarn.nix    | 6485 -----------------------
 3 files changed, 6 insertions(+), 12244 deletions(-)
 delete mode 100644 pkgs/applications/misc/kuro/yarn.lock
 delete mode 100644 pkgs/applications/misc/kuro/yarn.nix

[nixlore: this patch is 554413 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/misc/kuro/default.nix b/pkgs/applications/misc/kuro/default.nix
diff --git a/pkgs/applications/misc/kuro/yarn.lock b/pkgs/applications/misc/kuro/yarn.lock
diff --git a/pkgs/applications/misc/kuro/yarn.nix b/pkgs/applications/misc/kuro/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/26f44f7d2e683758a44636e81de9dedbd868ad6a.patch
