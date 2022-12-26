From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvim teal maker
Date: Mon, 26 Dec 2022 17:48:20 +0000
Message-ID: <207759.rc1057308429@nixpkgs.nixlore.dev>
In-Reply-To: <207759.rc1057011662@nixpkgs.nixlore.dev>
References: <207759@nixpkgs.nixlore.dev> <207759.rc1057011662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207759#discussion_r1057308429
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -673,6 +673,10 @@ self: super: {
>      dependencies = with self; [ plenary-nvim ];
>    });
>  
> +  nvim-teal-maker = super.nvim-teal-maker.overrideAttrs (old: {
> +    buildInputs = [ luaPackages.cyan luaPackages.tl ];

I think it's fine to require extra set up since patching seems non-trivial
