From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listmonk.frontend: use fetchYarnDeps
Date: Wed, 06 Sep 2023 16:40:10 +0000
Message-ID: <253657.patch.6083d3d51f7e@nixpkgs.nixlore.dev>
In-Reply-To: <253657@nixpkgs.nixlore.dev>
References: <253657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253657/commits/6083d3d51f7e81cda84dd0ce1ea577257da25a0c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/listmonk/frontend.nix |     9 +-
 pkgs/servers/mail/listmonk/package.json |    14 +-
 pkgs/servers/mail/listmonk/yarn.lock    | 10337 --------------------
 pkgs/servers/mail/listmonk/yarn.nix     | 11085 ----------------------
 4 files changed, 14 insertions(+), 21431 deletions(-)
 delete mode 100644 pkgs/servers/mail/listmonk/yarn.lock
 delete mode 100644 pkgs/servers/mail/listmonk/yarn.nix

[nixlore: this patch is 953405 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/mail/listmonk/frontend.nix b/pkgs/servers/mail/listmonk/frontend.nix
diff --git a/pkgs/servers/mail/listmonk/package.json b/pkgs/servers/mail/listmonk/package.json
diff --git a/pkgs/servers/mail/listmonk/yarn.lock b/pkgs/servers/mail/listmonk/yarn.lock
diff --git a/pkgs/servers/mail/listmonk/yarn.nix b/pkgs/servers/mail/listmonk/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6083d3d51f7e81cda84dd0ce1ea577257da25a0c.patch
