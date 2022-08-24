From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cairo-lang: init at 0.9.1
Date: Wed, 24 Aug 2022 19:11:54 +0000
Message-ID: <187319.rc954200633@nixpkgs.nixlore.dev>
In-Reply-To: <187319.rc950777255@nixpkgs.nixlore.dev>
References: <187319@nixpkgs.nixlore.dev> <187319.rc950777255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187319#discussion_r954200633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairo-lang/default.nix b/pkgs/development/python-modules/cairo-lang/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  buildInputs = [ gmp ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # There seems to be no test included in the ZIP release…
> +  doCheck = false;

I don't know but should be fine for now I hope.
