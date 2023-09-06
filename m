From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gotify-server: use fetchYarnDeps
Date: Wed, 06 Sep 2023 02:54:15 +0000
Message-ID: <253565.patch.07210ffa8299@nixpkgs.nixlore.dev>
In-Reply-To: <253565@nixpkgs.nixlore.dev>
References: <253565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253565/commits/07210ffa829984290e143a43f5314406cb9e6aac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gotify/ui.nix       |     7 +-
 pkgs/servers/gotify/yarndeps.nix | 13301 -----------------------------
 2 files changed, 6 insertions(+), 13302 deletions(-)
 delete mode 100644 pkgs/servers/gotify/yarndeps.nix

[nixlore: this patch is 602979 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
diff --git a/pkgs/servers/gotify/yarndeps.nix b/pkgs/servers/gotify/yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/07210ffa829984290e143a43f5314406cb9e6aac.patch
