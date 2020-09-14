From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.presenting-vim: init at 2018-11-25
Date: Mon, 14 Sep 2020 00:55:17 +0000
Message-ID: <97877.rc487602263@nixpkgs.nixlore.dev>
In-Reply-To: <97877.rc487513791@nixpkgs.nixlore.dev>
References: <97877@nixpkgs.nixlore.dev> <97877.rc487513791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97877#discussion_r487602263
X-GitHub-Login: kalbasit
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

Looks like it was introduced in 2bc02f29256c0ba5c366330405502637c73c1fd1 (https://github.com/NixOS/nixpkgs/pull/97128) but was not introduced properly. I'll add it back in this PR.
