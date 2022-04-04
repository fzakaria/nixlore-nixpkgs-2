From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 13:41:52 +0000
Message-ID: <167016.rc841751715@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841717032@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841717032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841751715
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -0,0 +1,55 @@
> [...]
> +    Test CUDA packages.
> +
> +    This release file will not be tested on hydra.nixos.org
> +    because it requires unfree software.
> +
> +    Test for example like this:
> +
> +        $ hydra-eval-jobs pkgs/top-level/release-cuda.nix --option restrict-eval false -I foo=. --arg nixpkgs '{ outPath = ./.; revCount = 0; shortRev = "aabbcc"; }'

https://gist.github.com/SomeoneSerge/dfae5bb0681abc53a760298d1b7d3378
