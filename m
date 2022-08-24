From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cairo-lang: init at 0.9.1
Date: Wed, 24 Aug 2022 18:46:16 +0000
Message-ID: <187319.rc954172101@nixpkgs.nixlore.dev>
In-Reply-To: <187319.rc950777255@nixpkgs.nixlore.dev>
References: <187319@nixpkgs.nixlore.dev> <187319.rc950777255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187319#discussion_r954172101
X-GitHub-Login: RaitoBezarius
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

@SuperSandro2000 If you are fine with this package, I will revisit in a later version, `cairo-lang` is planning to release a new one in ~4-6 months, apparently, it may be easier to package it from then.
