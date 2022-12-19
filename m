From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Mon, 19 Dec 2022 14:47:17 +0000
Message-ID: <167670.rc1052289739@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.6db96122047f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1052289739
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
> @@ -0,0 +1,54 @@
> [...]
> +      mkdir -p $out/sources
> +      cp -r ./* $out/sources/
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/outputs
> +      cp -r ./* $out/outputs/
> +    '';

Can you add comments here explaining what's going on?
