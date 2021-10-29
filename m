From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] statix: init at 0.3.1; vimPlugins.statix: init at 0.1.0
Date: Fri, 29 Oct 2021 15:07:59 +0000
Message-ID: <143064.rc739315400@nixpkgs.nixlore.dev>
In-Reply-To: <143064.patch.19fec7306e6f@nixpkgs.nixlore.dev>
References: <143064@nixpkgs.nixlore.dev> <143064.patch.19fec7306e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143064#discussion_r739315400
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -527,6 +528,21 @@ self: super: {
> [...]
>    });
>  
> +  statix = buildVimPluginFrom2Nix rec {
> +    inherit (statix) pname src meta;
> +    version = "0.1.0";
> +    dependencies = with self; [ statix ];
> +    postPatch = ''
> +      # check that version is update to date

```suggestion
      # check that version is up to date
```
