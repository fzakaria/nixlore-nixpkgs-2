From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: cleanup overrides
Date: Tue, 13 Apr 2021 18:46:34 +0000
Message-ID: <119356.rc612694503@nixpkgs.nixlore.dev>
In-Reply-To: <119356.patch.c486c185eca6@nixpkgs.nixlore.dev>
References: <119356@nixpkgs.nixlore.dev> <119356.patch.c486c185eca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119356#discussion_r612694503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -1,146 +1,91 @@
> [...]
> +, skim # skim, skim-vim
> +, sqlite # sql-nvim
> +, stylish-haskell # vim-stylish-haskell
> +, tabnine # compe-tabine, completion-tabnine
> +, vim # unicode-vim, vim-hier
> +, which # vimproc-vim
> +, xkb-switch # vim-xkbswitch
> +, ycmd # YouCompleteMe

I wouldn't want to manage those as they are quickly out of date. We can use nixpkgs-hammering to find unused ones.
