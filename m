From: "hmajid2301" <hmajid2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-navbuddy: add dependencies
Date: Fri, 22 Sep 2023 08:56:35 +0000
Message-ID: <256584.rc1334099592@nixpkgs.nixlore.dev>
In-Reply-To: <256584.rc1333684536@nixpkgs.nixlore.dev>
References: <256584@nixpkgs.nixlore.dev> <256584.rc1333684536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256584#discussion_r1334099592
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -850,6 +850,10 @@ self: super: {
>      dontBuild = true;
>    };
>  
> +  nvim-navbuddy = super.nvim-navbuddy.overrideAttrs {
> +    dependencies = with self; [ nvim-lspconfig nvim-navic  ];

I thought I added this I'm, how strange. Thanks.
