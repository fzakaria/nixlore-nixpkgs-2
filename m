From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Wed, 28 Oct 2020 12:43:44 +0000
Message-ID: <101265.rc513411320@nixpkgs.nixlore.dev>
In-Reply-To: <101265.patch.2f98b6991700@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.patch.2f98b6991700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r513411320
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23912,15 +23912,16 @@ in
>  
>    vimpc = callPackage ../applications/audio/vimpc { };
>  
> -  wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };
> -
> +  wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };

It would be nice to have a small comment on what "Unstable" exactly means ("If you use this API in your config, it might break").
