From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.manim: 0.16.0.post0 -> 0.17.2
Date: Tue, 14 Feb 2023 00:57:39 +0000
Message-ID: <212484.rc1105179425@nixpkgs.nixlore.dev>
In-Reply-To: <212484.patch.6f38d510090f@nixpkgs.nixlore.dev>
References: <212484@nixpkgs.nixlore.dev> <212484.patch.6f38d510090f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212484#discussion_r1105179425
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
> @@ -38,45 +65,42 @@ let
> [...]
>      substituteInPlace pyproject.toml \
>        --replace "--no-cov-on-fail --cov=manim --cov-report xml --cov-report term" "" \
> -      --replace 'cloup = "^0.13.0"' 'cloup = "*"' \
> -      --replace 'mapbox-earcut = "^0.12.10"' 'mapbox-earcut = "*"' \
> -      --replace 'click = ">=7.2<=9.0"' 'click = ">=7.2,<=9.0"' # https://github.com/ManimCommunity/manim/pull/2954
> +      --replace 'cloup = "^0.13.0"' 'cloup = "*"'
> +  #     --replace 'mapbox-earcut = "^0.12.10"' 'mapbox-earcut = "*"' \
> +  #     --replace 'click = ">=7.2<=9.0"' 'click = ">=7.2,<=9.0"' # https://github.com/ManimCommunity/manim/pull/2954

If these are no longer needed, I'd remove the lines entirely instead of commenting them out.
