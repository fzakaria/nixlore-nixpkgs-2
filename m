From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-mux-ctrl: init at 2020-02-17
Date: Sat, 29 Aug 2020 00:45:06 +0000
Message-ID: <94416.rc479585833@nixpkgs.nixlore.dev>
In-Reply-To: <94416.rc479582740@nixpkgs.nixlore.dev>
References: <94416@nixpkgs.nixlore.dev> <94416.rc479582740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94416#discussion_r479585833
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sd-mux-ctrl/default.nix b/pkgs/tools/misc/sd-mux-ctrl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +
> +  buildInputs = [ libftdi1 popt ];
> +
> +  postInstall = ''
> +    install -D -m 644 ../doc/man/${pname}.1 $out/share/man/man1/${pname}.1

Definitely makes sense
