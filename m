From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-coverage: init at 2023-05-26
Date: Mon, 19 Jun 2023 14:29:04 +0000
Message-ID: <238544.rc1234142558@nixpkgs.nixlore.dev>
In-Reply-To: <238544.patch.13a7c6fc5e3e@nixpkgs.nixlore.dev>
References: <238544@nixpkgs.nixlore.dev> <238544.patch.13a7c6fc5e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238544#discussion_r1234142558
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -799,6 +799,10 @@ self: super: {
>      dependencies = with self; [ plenary-nvim ];
>    });
>  
> +  nvim-coverage = super.nvim-coverage.overrideAttrs(old: {
> +    dependencies = with super; [ plenary-nvim ];

```suggestion
    dependencies = with self; [ plenary-nvim ];
```
