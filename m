From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.noice-nvim: init at 2022-10-04
Date: Tue, 04 Oct 2022 21:43:48 +0000
Message-ID: <194493.rc987355672@nixpkgs.nixlore.dev>
In-Reply-To: <194493.patch.ffc2fd29aa4a@nixpkgs.nixlore.dev>
References: <194493@nixpkgs.nixlore.dev> <194493.patch.ffc2fd29aa4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194493#discussion_r987355672
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -612,6 +612,10 @@ self: super: {
>      dependencies = with self; [ plenary-nvim ];
>    });
>  
> +  noice-nvim = super.noice-nvim.overrideAttrs(old: {
> +    dependencies = with self; [ nui-nvim nvim-notify nvim-cmp ];

not sure but I think nvim-cmp has become optional in the latest release ?
