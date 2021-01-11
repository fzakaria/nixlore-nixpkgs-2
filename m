From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: add vim-closer
Date: Mon, 11 Jan 2021 09:19:21 +0000
Message-ID: <108949.rc554909603@nixpkgs.nixlore.dev>
In-Reply-To: <108949.rc554619666@nixpkgs.nixlore.dev>
References: <108949@nixpkgs.nixlore.dev> <108949.rc554619666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108949#discussion_r554909603
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -395,6 +395,15 @@ self: super: {
>      passthru.python3Dependencies = ps: with ps; [ beancount ];
>    });
>  
> +  vim-closer = super.vim-closer.overrideAttrs(old: {
> +    patches = [
> +      (substituteAll {
> +        src = ./patches/vim-closer/fix-tag.patch;

thanks for feedback, fixed
