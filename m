From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: prefer queries from grammar repo
Date: Mon, 04 Oct 2021 20:22:33 +0000
Message-ID: <140524.c933826588@nixpkgs.nixlore.dev>
In-Reply-To: <140524@nixpkgs.nixlore.dev>
References: <140524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140524#issuecomment-933826588
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, seems it also breaks cpp highlight since tree-sitter-cpp contains only cpp highlight without inherit c.
I doubt that if it is the correct way to fix the mismatch of nvim-treesitter and tree-sitter grammars.
Anyone help?

The reason why I made this PR is that tree-sitter-toml's queries is newer than nvim-treesitter's, and updating tree-sitter grammars(parsers) cause some nvim-treesitter's builtin queries break (they become unsync and outdated).
