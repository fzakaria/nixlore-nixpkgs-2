From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tup: init at 0.7.11
Date: Sat, 29 Jan 2022 23:56:23 +0000
Message-ID: <157205.rc795105921@nixpkgs.nixlore.dev>
In-Reply-To: <157205.patch.11f054c74ac8@nixpkgs.nixlore.dev>
References: <157205@nixpkgs.nixlore.dev> <157205.patch.11f054c74ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157205#discussion_r795105921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -643,6 +644,23 @@ self: super: {
>      dependencies = with self; [ telescope-nvim ];
>    });
>  
> +  tup =
> +    let
> +      # Based on the comment at the top of the file

```suggestion
      # Based on the comment at the top of https://github.com/gittup/tup/blob/master/contrib/syntax/tup.vim
```
