From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uivonim: use buildNpmPackage
Date: Wed, 16 Aug 2023 03:44:21 +0000
Message-ID: <249452.patch.0895c5896e07@nixpkgs.nixlore.dev>
In-Reply-To: <249452@nixpkgs.nixlore.dev>
References: <249452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249452/commits/0895c5896e0723a273c14efda1fb69fbafb043d2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/uivonim/default.nix |   58 +-
 .../applications/editors/uivonim/package.json |   71 -
 pkgs/applications/editors/uivonim/yarn.lock   | 5062 ---------------
 pkgs/applications/editors/uivonim/yarn.nix    | 5725 -----------------
 4 files changed, 15 insertions(+), 10901 deletions(-)
 delete mode 100644 pkgs/applications/editors/uivonim/package.json
 delete mode 100644 pkgs/applications/editors/uivonim/yarn.lock
 delete mode 100644 pkgs/applications/editors/uivonim/yarn.nix

[nixlore: this patch is 453337 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/uivonim/default.nix b/pkgs/applications/editors/uivonim/default.nix
diff --git a/pkgs/applications/editors/uivonim/package.json b/pkgs/applications/editors/uivonim/package.json
diff --git a/pkgs/applications/editors/uivonim/yarn.lock b/pkgs/applications/editors/uivonim/yarn.lock
diff --git a/pkgs/applications/editors/uivonim/yarn.nix b/pkgs/applications/editors/uivonim/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0895c5896e0723a273c14efda1fb69fbafb043d2.patch
