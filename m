From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:48:25 +0000
Message-ID: <108562.rc558781625@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558593356@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558593356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558781625
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/vrml/default.nix b/pkgs/development/octave-modules/vrml/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    linear-algebra
> +    miscellaneous
> +    struct
> +    statistics
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://octave.sourceforge.io/${pname}/index.html";

Other than hard-coding in the `${pname}` of the package, I don't know an alternative to make this URL easier to resolve. Unless, that's what you're suggesting.
