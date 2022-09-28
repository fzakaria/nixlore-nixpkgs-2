From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nodePackages: patch node2nix for npm v7+ and switch to building package set with current nodejs
Date: Wed, 28 Sep 2022 14:04:29 +0000
Message-ID: <193337.patch.b3ec8d4b4d6d@nixpkgs.nixlore.dev>
In-Reply-To: <193337@nixpkgs.nixlore.dev>
References: <193337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193337/commits/b3ec8d4b4d6db4ecc8c45478953dcc0a5df1d6eb
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |    12 +
 .../manual/release-notes/rl-2211.section.md   |     2 +
 .../extensions/rust-analyzer/default.nix      |     2 +-
 .../development/node-packages/composition.nix |     2 +-
 pkgs/development/node-packages/generate.sh    |     2 +-
 pkgs/development/node-packages/node-env.nix   |   106 +-
 .../node-packages/node-packages.nix           | 15484 ++++++++++++----
 pkgs/development/node-packages/overrides.nix  |    40 +-
 pkgs/top-level/all-packages.nix               |     7 +-
 9 files changed, 12274 insertions(+), 3383 deletions(-)

[nixlore: this patch is 1166295 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
diff --git a/pkgs/applications/editors/vscode/extensions/rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-analyzer/default.nix
diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b3ec8d4b4d6db4ecc8c45478953dcc0a5df1d6eb.patch
