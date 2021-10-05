From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: prefer queries from grammar repo
Date: Tue, 05 Oct 2021 07:29:31 +0000
Message-ID: <140524.c934142535@nixpkgs.nixlore.dev>
In-Reply-To: <140524@nixpkgs.nixlore.dev>
References: <140524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140524#issuecomment-934142535
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also my neovim healthcheck is not showing any toml

You can try `"foo\nbar" = "foo\nbar"`. The key string can not highlighted on nvim 0.5.
I just submit a PR https://github.com/nvim-treesitter/nvim-treesitter/pull/1903 days before to fix nvim-treesitter's (about 1 year) outdated queries, but it can only benefit nvim nightly users since nixpkgs use `0.5-compat`.

> queries should hopefully not have as many breaking changes as things stabilize a bit more

So do you think we should stick on nvim-treesitter's queries and submit fixes to it when something mismatched?
