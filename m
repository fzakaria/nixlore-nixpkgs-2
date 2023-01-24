From: "jjant" <jjant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer's wrapper shouldn't set `RUST_SRC_PATH`
Date: Tue, 24 Jan 2023 16:36:56 +0000
Message-ID: <212439.c1402244068@nixpkgs.nixlore.dev>
In-Reply-To: <212439@nixpkgs.nixlore.dev>
References: <212439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212439#issuecomment-1402244068
X-GitHub-Login: jjant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, yeah I'm using neovim's built in LSP (or rather, it through [`rust-tools`](https://github.com/simrat39/rust-tools.nvim)).

I'm not opening `RUST_SRC_PATH` directly, but rather my own project.
To get to the point in the screenshot, I used `vim.lsp.buf.definition()` on a `use std::path::Path;` import in my code.

I'll try setting that flag to false, but afaik it should be like that by default 🤔
