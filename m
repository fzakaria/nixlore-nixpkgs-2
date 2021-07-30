From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.onedark-nvim: Add lush-nvim dependency
Date: Fri, 30 Jul 2021 13:02:36 +0000
Message-ID: <131987.rc679907691@nixpkgs.nixlore.dev>
In-Reply-To: <131987.patch.51e5beafb163@nixpkgs.nixlore.dev>
References: <131987@nixpkgs.nixlore.dev> <131987.patch.51e5beafb163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131987#discussion_r679907691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -433,6 +433,10 @@ self: super: {
>        });
>    });
>  
> +  onedark-nvim = super.onedark-nvim.overrideAttrs (old: {
> +    dependencies = with super; [ lush-nvim ];

```suggestion
    dependencies = with self; [ lush-nvim ];
```
