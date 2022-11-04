From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update
Date: Fri, 04 Nov 2022 16:18:26 +0000
Message-ID: <199466.c1303827958@nixpkgs.nixlore.dev>
In-Reply-To: <199466@nixpkgs.nixlore.dev>
References: <199466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199466#issuecomment-1303827958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please run `pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py` as well and commit it as `vimPlugins.nvim-treesitter: update grammars`
> 
> note: there were some changes to the update script that was just merged into master so you might want to rebase first

I don't have time for that. Let's revert the other PR instead: https://github.com/NixOS/nixpkgs/pull/199541

EDIT: I see @SuperSandro2000 did it for me.
