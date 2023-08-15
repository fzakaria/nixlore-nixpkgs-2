From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Tue, 15 Aug 2023 15:02:53 +0000
Message-ID: <248762.c1679089868@nixpkgs.nixlore.dev>
In-Reply-To: <248762@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#issuecomment-1679089868
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly lgtm aside from some issues with squashing

- `vimPlugins.vim-graphical-preview: init at 2022-11-28` should be squashed into `vimPlugins.nvim-treesitter: update grammars`
- `adding alias for image-nvim` should be squashed into `vimPlugins.image-nvim: init at 2023-06-08` instead of `vimPlugins.nvim-julia-autotest: init at 2022-10-31`
- and please remove the extra messages (`wip` e.t.c) and only keep the first line of commit messages
