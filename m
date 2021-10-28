From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] statix: init at 0.3.1; vimPlugins.statix: init at 0.1.0
Date: Thu, 28 Oct 2021 12:59:42 +0000
Message-ID: <143064.rc738364354@nixpkgs.nixlore.dev>
In-Reply-To: <143064.rc737988221@nixpkgs.nixlore.dev>
References: <143064@nixpkgs.nixlore.dev> <143064.rc737988221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143064#discussion_r738364354
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -527,6 +528,16 @@ self: super: {
>      '';
>    });
>  
> +  statix = buildVimPluginFrom2Nix {
> +    inherit (statix) pname version src meta;

At the moment, it is listed only in the [flake file](https://github.com/nerdypepper/statix/blob/c3cede18c9440d05385f0a7fd7ae2ef628ce74aa/flake.nix#L81), but I intend to write plugin headers (take fugitive for example):
```
" fugitive.vim - A Git wrapper so awesome, it should be illegal
" Maintainer:   Tim Pope <http://tpo.pe/>
" Version:      3.4
```
