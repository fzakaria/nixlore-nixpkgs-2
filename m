From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: use fetchYarnDeps
Date: Wed, 06 Sep 2023 03:05:31 +0000
Message-ID: <253567.patch.f5f1fe818098@nixpkgs.nixlore.dev>
In-Reply-To: <253567@nixpkgs.nixlore.dev>
References: <253567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253567/commits/f5f1fe818098ed54a0e0c111c108cce7582d4074
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/outline/default.nix |     6 +-
 pkgs/servers/web-apps/outline/yarn.lock   | 13778 ------------------
 pkgs/servers/web-apps/outline/yarn.nix    | 15013 --------------------
 3 files changed, 5 insertions(+), 28792 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/outline/yarn.lock
 delete mode 100644 pkgs/servers/web-apps/outline/yarn.nix

[nixlore: this patch is 1324276 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
diff --git a/pkgs/servers/web-apps/outline/yarn.lock b/pkgs/servers/web-apps/outline/yarn.lock
diff --git a/pkgs/servers/web-apps/outline/yarn.nix b/pkgs/servers/web-apps/outline/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f5f1fe818098ed54a0e0c111c108cce7582d4074.patch
