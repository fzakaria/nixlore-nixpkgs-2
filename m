From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Vim plugins: added new and updated
Date: Tue, 30 Nov 2021 17:09:13 +0000
Message-ID: <147938.rc759490559@nixpkgs.nixlore.dev>
In-Reply-To: <147938.rc759471729@nixpkgs.nixlore.dev>
References: <147938@nixpkgs.nixlore.dev> <147938.rc759471729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147938#discussion_r759490559
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -661,6 +665,10 @@ self: super: {
>      };
>    });
>  
> +  venn-nvim = super.venn-nvim.overrideAttrs (old: {

Thanks! Good point. Fixed. :)
