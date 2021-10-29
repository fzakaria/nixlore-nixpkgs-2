From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lemmy-ui: use fetchyarndeps
Date: Fri, 29 Oct 2021 08:54:55 +0000
Message-ID: <143611.patch.4fa0e10135f2@nixpkgs.nixlore.dev>
In-Reply-To: <143611@nixpkgs.nixlore.dev>
References: <143611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143611/commits/4fa0e10135f29f516c2e834392db0602cc079b2c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lemmy: remove yarn.nix
---
 pkgs/servers/web-apps/lemmy/ui.nix   |   13 +-
 pkgs/servers/web-apps/lemmy/yarn.nix | 9221 --------------------------
 pkgs/top-level/all-packages.nix      |    4 +-
 3 files changed, 11 insertions(+), 9227 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/lemmy/yarn.nix

[nixlore: this patch is 364815 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
diff --git a/pkgs/servers/web-apps/lemmy/yarn.nix b/pkgs/servers/web-apps/lemmy/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4fa0e10135f29f516c2e834392db0602cc079b2c.patch
