From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 04 Dec 2021 12:02:13 +0000
Message-ID: <147658.c986016339@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-986016339
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you are including the grammars, the problem occurs when you compile the grammars yourself

Right, so you are working on some custom unofficial grammar, which is not listed at https://github.com/tree-sitter/tree-sitter/blob/master/docs/index.md and you want to be able to compile it directly from neovim during development?

The ["nix way" of including your grammar in neovim](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#tree-sitter) would be packaging it in this subtree https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/tools/parsing/tree-sitter, is that not feasible?
