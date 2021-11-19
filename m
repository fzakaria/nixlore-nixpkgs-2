From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autosuggestions: add config to control whether suggestions are asynchronous
Date: Fri, 19 Nov 2021 01:11:13 +0000
Message-ID: <142839.rc752791442@nixpkgs.nixlore.dev>
In-Reply-To: <142839.rc752130363@nixpkgs.nixlore.dev>
References: <142839@nixpkgs.nixlore.dev> <142839.rc752130363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142839#discussion_r752791442
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh-autosuggestions.nix b/nixos/modules/programs/zsh/zsh-autosuggestions.nix
> @@ -56,6 +63,7 @@ in
>  
>        export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="${cfg.highlightStyle}"
>        export ZSH_AUTOSUGGEST_STRATEGY=("${cfg.strategy}")
> +      ${if !cfg.async then "unset ZSH_AUTOSUGGEST_USE_ASYNC" else ""}

@SuperSandro2000 fixed, thanks.
