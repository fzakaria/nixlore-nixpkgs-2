From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.presenting-vim: init at 2018-11-25
Date: Sun, 13 Sep 2020 23:29:12 +0000
Message-ID: <97877.rc487591469@nixpkgs.nixlore.dev>
In-Reply-To: <97877.rc487513791@nixpkgs.nixlore.dev>
References: <97877@nixpkgs.nixlore.dev> <97877.rc487513791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97877#discussion_r487591469
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -135,18 +135,6 @@ let
> [...]
> -      owner = "prabirshrestha";
> -      repo = "asyncomplete.vim";
> -      rev = "0d4ec1805d50fd39b8b41626e0761736feb307d0";
> -      sha256 = "0lcqdh51fd8lx1g02dcwrfnnx3zfm71g57nv2pmin5ap7qgh8kir";
> -    };
> -    meta.homepage = "https://github.com/prabirshrestha/asyncomplete.vim/";
> -  };
> -

This was done by `update.py`. It looks like the package has a new owner on GitHub, and the `update.py` script follows redirect links. A recent PR I made for vimPlugins featured the same update.
