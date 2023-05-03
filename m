From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nest-cli: repackage using buildNpmPackage
Date: Wed, 03 May 2023 15:25:29 +0000
Message-ID: <229692.patch.2a9a75da14ea@nixpkgs.nixlore.dev>
In-Reply-To: <229692@nixpkgs.nixlore.dev>
References: <229692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229692/commits/2a9a75da14eae8c1cc77c4c2902a496372718609
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix    |     1 +
 .../node-packages/main-programs.nix           |     1 -
 .../node-packages/node-packages.json          |     1 -
 .../node-packages/node-packages.nix           |   318 -
 pkgs/development/tools/nest-cli/default.nix   |    32 +
 .../tools/nest-cli/package-lock.json          | 15970 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     2 +
 7 files changed, 16005 insertions(+), 320 deletions(-)
 create mode 100644 pkgs/development/tools/nest-cli/default.nix
 create mode 100644 pkgs/development/tools/nest-cli/package-lock.json

[nixlore: this patch is 622694 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/tools/nest-cli/default.nix b/pkgs/development/tools/nest-cli/default.nix
diff --git a/pkgs/development/tools/nest-cli/package-lock.json b/pkgs/development/tools/nest-cli/package-lock.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2a9a75da14eae8c1cc77c4c2902a496372718609.patch
