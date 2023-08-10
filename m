From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Thu, 10 Aug 2023 08:44:29 +0000
Message-ID: <203093.rc1289779449@nixpkgs.nixlore.dev>
In-Reply-To: <203093.rc1286395514@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.rc1286395514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1289779449
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-7JE8xKryf7sjvlUjDH7jUMm7CyirjPbmWo+reWeGIlc=";
> +  };
> +
> +  passthru.optional-dependencies = {
> +    withMatplotlib = [ matplotlib ];
> +    withMatrices = [ numpy ];
> +    withQuantities = [ numpy quantities ];

> Names should mach the corresponding extras [here](https://github.com/JelteF/PyLaTeX/blob/2050b14d8d7ed4fe788c769afec6816e2b703355/setup.py#L30-L37)

Should be fixed now 👍
