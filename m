From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_neovimUtils.grammarToPlugin:_install_tree-sitte?= =?utf-8?q?r_grammars_for_neovim_=E2=80=A6?=
Date: Tue, 30 May 2023 17:21:02 +0000
Message-ID: <234993.c1568797526@nixpkgs.nixlore.dev>
In-Reply-To: <234993@nixpkgs.nixlore.dev>
References: <234993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234993#issuecomment-1568797526
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we sometimes dont want those queries

I don't think using `nvim-treesitter.grammarToPlugin` would include `nvim-treesitter` in the closure. It is just under the `nvim-treesitter` because IIRC putting parsers under the `parser` directory is a `nvim-treesitter` convention, but not a neovim one.

> Having to run grammarToPlugin for every grammar is annoying. Maybe we can just create these plugins in vim/overrides.nix ?

Isn't that what `nvim-treesitter.grammarPlugins` does?
