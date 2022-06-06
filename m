From: "cid-chan" <cid-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: Add to pythonPackages
Date: Mon, 06 Jun 2022 16:24:22 +0000
Message-ID: <175770.rc890321202@nixpkgs.nixlore.dev>
In-Reply-To: <175770.rc889170136@nixpkgs.nixlore.dev>
References: <175770@nixpkgs.nixlore.dev> <175770.rc889170136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175770#discussion_r890321202
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  # additional bindings for loading videos of different formats.
> +  # This presents another reason keeping vapoursynth
> +  # without its python bindings might be beneficial.
> +  inherit (vapoursynth) src version;
> +  buildInputs = [
> +    vapoursynth
> +    cython
> +  ];

Why not just run the unit-tests? They do in fact import vapoursynth :)
