From: "cid-chan" <cid-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: Add to pythonPackages
Date: Wed, 01 Jun 2022 16:32:40 +0000
Message-ID: <175770.rc887011014@nixpkgs.nixlore.dev>
In-Reply-To: <175770.rc887000112@nixpkgs.nixlore.dev>
References: <175770@nixpkgs.nixlore.dev> <175770.rc887000112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175770#discussion_r887011014
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10808,6 +10808,10 @@ in {
>  
>    vallox-websocket-api = callPackage ../development/python-modules/vallox-websocket-api { };
>  
> +  vapoursynth = callPackage ../development/python-modules/vapoursynth {
> +    inherit (pkgs) vapoursynth;
> +  };

Improbable.

VapourSynth is a compiled module. This means, the build output is bound to the python interpreter.
