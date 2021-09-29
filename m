From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.markdown-preview-nvim: fix node dependencies
Date: Wed, 29 Sep 2021 02:15:44 +0000
Message-ID: <139827.patch.2d1cfc588248@nixpkgs.nixlore.dev>
In-Reply-To: <139827@nixpkgs.nixlore.dev>
References: <139827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139827/commits/2d1cfc588248909680b6800dc26d0c1385287092
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 3152 +++++++++--------
 .../fix-node-paths.patch                      |   46 +
 .../markdown-preview-nvim/package.json        |   17 +
 pkgs/misc/vim-plugins/overrides.nix           |   25 +
 5 files changed, 1698 insertions(+), 1543 deletions(-)
 create mode 100644 pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
 create mode 100644 pkgs/misc/vim-plugins/markdown-preview-nvim/package.json

[nixlore: this patch is 309914 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch b/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
diff --git a/pkgs/misc/vim-plugins/markdown-preview-nvim/package.json b/pkgs/misc/vim-plugins/markdown-preview-nvim/package.json
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2d1cfc588248909680b6800dc26d0c1385287092.patch
