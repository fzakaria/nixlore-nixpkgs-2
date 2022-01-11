From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.onedark-nvim: init at 2021-11-30
Date: Tue, 11 Jan 2022 02:17:40 +0000
Message-ID: <153045.rc781711322@nixpkgs.nixlore.dev>
In-Reply-To: <153045.rc781641557@nixpkgs.nixlore.dev>
References: <153045@nixpkgs.nixlore.dev> <153045.rc781641557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153045#discussion_r781711322
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -4762,6 +4762,18 @@ final: prev:
>      meta.homepage = "https://github.com/Th3Whit3Wolf/one-nvim/";
>    };
>  
> +  onedark-nvim = buildVimPluginFrom2Nix {

@auth0-apopelane 
Sorry, I'm going to send a PR to fix this as soon as I finish work. It will be a breaking change.
