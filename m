From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add vim-fzf-coauthorship
Date: Tue, 09 Nov 2021 14:45:53 +0000
Message-ID: <145146.rc745686175@nixpkgs.nixlore.dev>
In-Reply-To: <145146.rc745653236@nixpkgs.nixlore.dev>
References: <145146@nixpkgs.nixlore.dev> <145146.rc745653236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145146#discussion_r745686175
X-GitHub-Login: x10an14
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

Probably non-ascii (white)space sneaked in? If that's what you're referring to. Good catch though, will fix!
