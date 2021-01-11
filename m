From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: add vim-closer
Date: Mon, 11 Jan 2021 17:47:35 +0000
Message-ID: <108949.rc555229957@nixpkgs.nixlore.dev>
In-Reply-To: <108949.rc555217670@nixpkgs.nixlore.dev>
References: <108949@nixpkgs.nixlore.dev> <108949.rc555217670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108949#discussion_r555229957
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -395,6 +395,16 @@ self: super: {
>      passthru.python3Dependencies = ps: with ps; [ beancount ];
>    });
>  
> +  vim-closer = super.vim-closer.overrideAttrs(old: {
> +    dependencies = with super; [ vim-misc ];
> +    patches = [
> +      (fetchpatch {

done
