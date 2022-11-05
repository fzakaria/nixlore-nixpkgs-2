From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sat, 05 Nov 2022 23:22:19 +0000
Message-ID: <198606.c1304664098@nixpkgs.nixlore.dev>
In-Reply-To: <198606@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#issuecomment-1304664098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you run neovim with `nvim-treesitter.withPlugins (_: tree-sitter.allGrammars)` and run `:checkhealth`, you can see a bunch of errors from the incompatibilities of tree sitter grammars.

and if you are using such grammer in your current buffer than you get multiple lines of errors on many actions which makes the editor unusable.
