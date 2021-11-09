From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add vim-fzf-coauthorship
Date: Tue, 09 Nov 2021 14:12:13 +0000
Message-ID: <145146.rc745653236@nixpkgs.nixlore.dev>
In-Reply-To: <145146.patch.da5979728323@nixpkgs.nixlore.dev>
References: <145146@nixpkgs.nixlore.dev> <145146.patch.da5979728323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145146#discussion_r745653236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -772,6 +772,10 @@ self: super: {
>      ];
>    });
>  
> +  vim-fzf-coauthorship = super.vim-fzf-coauthorship.overrideAttrs (old: {
> +    dependencies = with self; [ vim-fzf ];

```suggestion
    dependencies = with self; [ vim-fzf ];
```

Why is this so red?
