From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: cleanup overrides
Date: Tue, 13 Apr 2021 18:47:18 +0000
Message-ID: <119356.rc612695001@nixpkgs.nixlore.dev>
In-Reply-To: <119356.patch.c486c185eca6@nixpkgs.nixlore.dev>
References: <119356@nixpkgs.nixlore.dev> <119356.patch.c486c185eca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119356#discussion_r612695001
X-GitHub-Login: SuperSandro2000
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

I am not feeling like proof reading all of this right now to spot any mistakes.
