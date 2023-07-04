From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.markdown-preview-nvim: fix plugin dependencies
Date: Tue, 04 Jul 2023 10:43:46 +0000
Message-ID: <229258.c1620008394@nixpkgs.nixlore.dev>
In-Reply-To: <229258@nixpkgs.nixlore.dev>
References: <229258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229258#issuecomment-1620008394
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rather than testing implementation details, wouldn't it be possible to test that the command in neovim works ? like you start neovim and run a `:MarkdownPreview` command and check that it doesn't raise any issue ? It would look more robust IMO
