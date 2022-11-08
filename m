From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Tue, 08 Nov 2022 12:27:25 +0000
Message-ID: <198606.c1307132032@nixpkgs.nixlore.dev>
In-Reply-To: <198606@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#issuecomment-1307132032
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what does that mean for `withPlugins` in tree-sitter then.

I don’t think it’s actually very useful to non-nvim users, so I feel like we should deprecate it and tell people to use `nvim-treesitter.withPlugins`.
