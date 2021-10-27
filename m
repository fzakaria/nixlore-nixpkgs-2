From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides: some more crates
Date: Wed, 27 Oct 2021 20:26:38 +0000
Message-ID: <143162.rc737819179@nixpkgs.nixlore.dev>
In-Reply-To: <143162.rc737748774@nixpkgs.nixlore.dev>
References: <143162@nixpkgs.nixlore.dev> <143162.rc737748774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143162#discussion_r737819179
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -184,6 +212,15 @@ in
> [...]
> +  servo-fontconfig-sys = attrs: {
> +    nativeBuildInputs = [ pkg-config ];
> +    buildInputs = [ freetype ];
> +  };
> +
> +  skia-bindings = attrs: {
> +    nativeBuildInputs = [ python2 ];
> +  };

@SuperSandro2000 That's a bit emberassing but I don't know anymore. I aggregated these overrides over the last months and tried to upstream them at once. Can't find `skia-bindings` nor `sdl2-sys` in my system closure, so I'll just remove these again.
