From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimUtils: buildVimPluginFrom2Nix renamed to buildVimPlugin
Date: Tue, 26 Sep 2023 18:59:59 +0000
Message-ID: <257487.patch.a48220311103@nixpkgs.nixlore.dev>
In-Reply-To: <257487@nixpkgs.nixlore.dev>
References: <257487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257487/commits/a4822031110382ddc5453fd720f62a598e0657df
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `from2Nix` suffix is a legacy from vim2nix but we dont use that anymore. It makes the name of the function unusual and long.
---
 doc/languages-frameworks/vim.section.md       |    2 +-
 .../manual/release-notes/rl-2311.section.md   |    3 +
 .../editors/vim/plugins/build-vim-plugin.nix  |    9 +-
 .../editors/vim/plugins/default.nix           |    6 +-
 .../editors/vim/plugins/generated.nix         | 2676 ++++++++---------
 .../editors/vim/plugins/get-plugins.nix       |    4 +-
 .../editors/vim/plugins/overrides.nix         |   38 +-
 .../editors/vim/plugins/update.py             |    4 +-
 .../editors/vim/plugins/vim-clap/default.nix  |    2 +-
 .../editors/vim/plugins/vim-utils.nix         |    3 +-
 .../vim/plugins/vim2nix/autoload/nix.vim      |    6 +-
 pkgs/test/vim/default.nix                     |    2 +-
 12 files changed, 1377 insertions(+), 1378 deletions(-)

[nixlore: this patch is 386309 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
diff --git a/pkgs/applications/editors/vim/plugins/get-plugins.nix b/pkgs/applications/editors/vim/plugins/get-plugins.nix
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
diff --git a/pkgs/applications/editors/vim/plugins/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/vim-clap/default.nix
diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
diff --git a/pkgs/applications/editors/vim/plugins/vim2nix/autoload/nix.vim b/pkgs/applications/editors/vim/plugins/vim2nix/autoload/nix.vim
diff --git a/pkgs/test/vim/default.nix b/pkgs/test/vim/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a4822031110382ddc5453fd720f62a598e0657df.patch
