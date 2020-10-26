From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3.pkgs.maturin: PEP 517 build backend
Date: Mon, 26 Oct 2020 15:06:14 +0000
Message-ID: <101771.rc512032841@nixpkgs.nixlore.dev>
In-Reply-To: <101771.rc512030421@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev> <101771.rc512030421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771#discussion_r512032841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maturin/default.nix b/pkgs/development/python-modules/maturin/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  maturin = "${maturin}/bin/maturin";
> +
> +  postPatch = ''
> +    substituteAllInPlace maturin/__init__.py
> +  '';
> +
> +  # No tests
> +  doCheck = false;

Its inherited.
