From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sympy: 1.6.2 -> 1.7.1
Date: Tue, 05 Jan 2021 19:30:12 +0000
Message-ID: <107663.rc552147086@nixpkgs.nixlore.dev>
In-Reply-To: <107663.rc552136167@nixpkgs.nixlore.dev>
References: <107663@nixpkgs.nixlore.dev> <107663.rc552136167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107663#discussion_r552147086
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "sympy";
> -  version = "1.6.2";
> +  version = "1.7.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1cfadcc80506e4b793f5b088558ca1fcbeaec24cd6fc86f1fdccaa3ee1d48708";
> +    sha256 = "sha256-o96SYel1Nbg7uGB7DaLH0DEmZQ+v6isniWV7Ipwkay4=";

There's a lot of packages with SRI hash in nixpkgs, so I believe it's allowed.
