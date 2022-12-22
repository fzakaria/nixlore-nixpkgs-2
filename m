From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.denops-gh-vim: init at 2022-11-15
Date: Thu, 22 Dec 2022 21:39:54 +0000
Message-ID: <207195.rc1055878977@nixpkgs.nixlore.dev>
In-Reply-To: <207195.rc1055830519@nixpkgs.nixlore.dev>
References: <207195@nixpkgs.nixlore.dev> <207195.rc1055830519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207195#discussion_r1055878977
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -338,6 +340,14 @@ self: super: {
>      dependencies = with self; [ nvim-yarp ];
>    });
>  
> +  denops-vim = super.denops-vim.overrideAttrs (old: {
> +    dependencies = [ deno ];

looking into that
