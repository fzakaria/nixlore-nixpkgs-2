From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3.pkgs.maturin: PEP 517 build backend
Date: Mon, 26 Oct 2020 17:08:56 +0000
Message-ID: <101771.rc512128220@nixpkgs.nixlore.dev>
In-Reply-To: <101771.rc512028739@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev> <101771.rc512028739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771#discussion_r512128220
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maturin/default.nix b/pkgs/development/python-modules/maturin/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    toml
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [

I also think it'd be clearer if user packages bring their own rust programs explicitly but not sure what's the norm there.
