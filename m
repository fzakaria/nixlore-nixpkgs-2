From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fzf: init module
Date: Sat, 12 Nov 2022 22:49:01 +0000
Message-ID: <200752.rc1020815299@nixpkgs.nixlore.dev>
In-Reply-To: <200752.patch.123cdd499040@nixpkgs.nixlore.dev>
References: <200752@nixpkgs.nixlore.dev> <200752.patch.123cdd499040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200752#discussion_r1020815299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -38,22 +45,19 @@ buildGoModule rec {
> [...]
>  
> -    mkdir -p $man/share/man
> -    cp -r man/man1 $man/share/man
> +    install -D plugin/* -t $out/share/vim-plugins/${pname}/plugin
>  
> -    mkdir -p $out/share/vim-plugins/${pname}
> -    cp -r plugin $out/share/vim-plugins/${pname}
> +    #Install shell integrations

```suggestion
    # Install shell integrations
```
