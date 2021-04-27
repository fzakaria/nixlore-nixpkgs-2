From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.gruvbox-nvim: init at 2021-04-23
Date: Tue, 27 Apr 2021 12:47:01 +0000
Message-ID: <120629.rc621173807@nixpkgs.nixlore.dev>
In-Reply-To: <120629.patch.d61fc4c2a3ce@nixpkgs.nixlore.dev>
References: <120629@nixpkgs.nixlore.dev> <120629.patch.d61fc4c2a3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120629#discussion_r621173807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -273,6 +273,10 @@ self: super: {
>      dependencies = with self; [ plenary-nvim ];
>    });
>  
> +  gruvbox-nvim = super.gruvbox-nvim.overrideAttrs (old: {
> +    dependencies = with super; [ lush-nvim ];

```suggestion
    dependencies = with self; [ lush-nvim ];
```
