From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim wrapper improvements
Date: Thu, 24 Mar 2022 23:13:25 +0000
Message-ID: <164994.rc834806147@nixpkgs.nixlore.dev>
In-Reply-To: <164994.rc833945104@nixpkgs.nixlore.dev>
References: <164994@nixpkgs.nixlore.dev> <164994.rc833945104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164994#discussion_r834806147
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -404,64 +405,81 @@ rec {
> [...]
> +          paths = [ (lib.lowPrio vim) bin ];
> +        });
>  
>      override = f: makeCustomizable (vim.override f);
>      overrideAttrs = f: makeCustomizable (vim.overrideAttrs f);
>    };
>  
> +  vimWithRC = throw "vimWithRC is deprecated, please use vim.customize instead";

Added release notes.
