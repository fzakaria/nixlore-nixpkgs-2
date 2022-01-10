From: "auth0-apopelane" <auth0-apopelane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.onedark-nvim: init at 2021-11-30
Date: Mon, 10 Jan 2022 23:06:47 +0000
Message-ID: <153045.rc781641557@nixpkgs.nixlore.dev>
In-Reply-To: <153045.patch.4b05200210ad@nixpkgs.nixlore.dev>
References: <153045@nixpkgs.nixlore.dev> <153045.patch.4b05200210ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153045#discussion_r781641557
X-GitHub-Login: auth0-apopelane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -4762,6 +4762,18 @@ final: prev:
>      meta.homepage = "https://github.com/Th3Whit3Wolf/one-nvim/";
>    };
>  
> +  onedark-nvim = buildVimPluginFrom2Nix {

@sei40kr @Mic92 this is a problem; there's an existing alias `onedark-nvim = onedarkpro-nvim`.
