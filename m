From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 17 Jan 2021 10:16:22 +0000
Message-ID: <108562.rc559132551@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558593356@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558593356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r559132551
X-GitHub-Login: SuperSandro2000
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

I suggest exactly that. It makes it easier to open links from the source. For search.nixos.org it does not matter.
