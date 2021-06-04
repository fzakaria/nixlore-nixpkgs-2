From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fheroes2: init at 0.9.4
Date: Fri, 04 Jun 2021 15:07:33 +0000
Message-ID: <125654.rc645646973@nixpkgs.nixlore.dev>
In-Reply-To: <125654.patch.e1b8ef38eae3@nixpkgs.nixlore.dev>
References: <125654@nixpkgs.nixlore.dev> <125654.patch.e1b8ef38eae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125654#discussion_r645646973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fheroes2/default.nix b/pkgs/games/fheroes2/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ihhub";
> +    repo = "fheroes2";
> +    rev = version;
> +    sha256 = "sha256-z+88tVsf4uyMFzNfZDKXo0cYqBCYn1ehX+A+e+aIfSg=";
> +  };
> +  nativeBuildInputs = [ gettext libpng SDL2 SDL2_image SDL2_mixer SDL2_ttf zlib ];

```suggestion
  };

  buildInputs = [ gettext libpng SDL2 SDL2_image SDL2_mixer SDL2_ttf zlib ];
```

or are any binaries called from those packages?
