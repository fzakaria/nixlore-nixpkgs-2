From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: allow extra Lua packages
Date: Wed, 01 Sep 2021 22:22:36 +0000
Message-ID: <136315.rc700613708@nixpkgs.nixlore.dev>
In-Reply-To: <136315.patch.84774060184b@nixpkgs.nixlore.dev>
References: <136315@nixpkgs.nixlore.dev> <136315.patch.84774060184b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136315#discussion_r700613708
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -50,6 +50,8 @@ in
>  
>      dontFixCmake = true;
>  
> +    inherit lua;

This type of thing usually go in "passthru" but looks like it works.
