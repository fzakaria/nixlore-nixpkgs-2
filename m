From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_neovimUtils.grammarToPlugin:_install_tree-sitte?= =?utf-8?q?r_grammars_for_neovim_=E2=80=A6?=
Date: Sat, 10 Jun 2023 06:47:36 +0000
Message-ID: <234993.c1585523022@nixpkgs.nixlore.dev>
In-Reply-To: <234993@nixpkgs.nixlore.dev>
References: <234993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234993#issuecomment-1585523022
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because IIRC putting parsers under the `parser` directory is a `nvim-treesitter` convention, but not a neovim one

Is it? `:h treesitter-parsers` states that it's a default search path. Otherwise you need to use an absolute path.
