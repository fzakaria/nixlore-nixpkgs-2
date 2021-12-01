From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter{,-textobjects}: use default branch and update
Date: Wed, 01 Dec 2021 23:31:37 +0000
Message-ID: <148124.c984153574@nixpkgs.nixlore.dev>
In-Reply-To: <148124@nixpkgs.nixlore.dev>
References: <148124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148124#issuecomment-984153574
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as treesitter is bound to evolve, they should/will create an 0.6 branch. Let's update then ?

In their [README](https://github.com/nvim-treesitter/nvim-treesitter), 
> Please consider the experience with this plug-in as experimental until Neovim 0.6 is released! 

I'd assume all their current development are based on Neovim 0.6, and there would be no such `0.6-compat` branch for compatibility reason. So as long as they are compatible, like other vim plugins all using HEAD, we should also switch them to `master` now.
