From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: cleanup overrides
Date: Tue, 13 Apr 2021 19:34:06 +0000
Message-ID: <119356.rc612722638@nixpkgs.nixlore.dev>
In-Reply-To: <119356.rc612695001@nixpkgs.nixlore.dev>
References: <119356@nixpkgs.nixlore.dev> <119356.rc612695001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119356#discussion_r612722638
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -1,146 +1,91 @@
> [...]
> -, nim
> +, impl
> +, reftools
>  }:
>  
>  self: super: {
>  
> -  vim2nix = buildVimPluginFrom2Nix {

Cool, thanks for the quick feedback on the arguments. 

FWIW, all the changes from here down are just me sorting the top-level attributes alphabetically (case-insensitive). So I don't think there's much to proofread.
