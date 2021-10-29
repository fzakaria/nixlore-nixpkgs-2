From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] statix: init at 0.3.1; vimPlugins.statix: init at 0.1.0
Date: Fri, 29 Oct 2021 14:03:30 +0000
Message-ID: <143064.rc739262416@nixpkgs.nixlore.dev>
In-Reply-To: <143064.rc739252738@nixpkgs.nixlore.dev>
References: <143064@nixpkgs.nixlore.dev> <143064.rc739252738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143064#discussion_r739262416
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -527,6 +528,17 @@ self: super: {
>      '';
>    });
>  
> +  statix = buildVimPluginFrom2Nix {
> +    inherit (statix) pname src meta;
> +    version = "0.1.0";

I added a `grep` check and a comment for it
