From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltachat-desktop: 1.28.2 -> 1.30.0
Date: Mon, 30 May 2022 15:24:06 +0000
Message-ID: <175488.patch.f6aff2dd80bc@nixpkgs.nixlore.dev>
In-Reply-To: <175488@nixpkgs.nixlore.dev>
References: <175488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175488/commits/f6aff2dd80bcf067ea2d7051505d2bb1ebbcd89c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/deltachat/deltachat-desktop/blob/v1.30.0/CHANGELOG.md
---
 .../deltachat-desktop/default.nix             |   30 +-
 .../libdeltachat-darwin-dylib.patch           |   53 -
 .../deltachat-desktop/package.json            |   27 +-
 .../deltachat-desktop/update.sh               |    2 +-
 .../node-packages/node-packages.nix           | 2872 +++++++++--------
 5 files changed, 1497 insertions(+), 1487 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/deltachat-desktop/libdeltachat-darwin-dylib.patch

[nixlore: this patch is 468265 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/libdeltachat-darwin-dylib.patch b/pkgs/applications/networking/instant-messengers/deltachat-desktop/libdeltachat-darwin-dylib.patch
diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/package.json b/pkgs/applications/networking/instant-messengers/deltachat-desktop/package.json
diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/update.sh b/pkgs/applications/networking/instant-messengers/deltachat-desktop/update.sh
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f6aff2dd80bcf067ea2d7051505d2bb1ebbcd89c.patch
