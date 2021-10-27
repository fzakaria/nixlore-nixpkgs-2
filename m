From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default-crate-overrides: some more crates
Date: Wed, 27 Oct 2021 18:41:36 +0000
Message-ID: <143162.rc737748774@nixpkgs.nixlore.dev>
In-Reply-To: <143162.patch.5733c8245097@nixpkgs.nixlore.dev>
References: <143162@nixpkgs.nixlore.dev> <143162.patch.5733c8245097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143162#discussion_r737748774
X-GitHub-Login: SuperSandro2000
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

Is that crate so important? If not please remove it again so that we get rid of python2 in this file.
