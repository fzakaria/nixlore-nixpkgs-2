From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Mon, 14 Jun 2021 18:10:08 +0000
Message-ID: <126633.rc651167779@nixpkgs.nixlore.dev>
In-Reply-To: <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r651167779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,22 @@ in
>  }
>  ```
>  
> +You can use the updater script to generate basic packages out of a custom vim
> +plugin list:
> +`
> +pkgs/misc/vim-plugins/update.py -i vim-plugin-names -o generated.nix --no-commit
> +`

````suggestion
```
pkgs/misc/vim-plugins/update.py -i vim-plugin-names -o generated.nix --no-commit
```
````
