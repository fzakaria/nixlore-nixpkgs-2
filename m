From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Octave packages: auto update script and fixes
Date: Sat, 31 Dec 2022 13:07:44 +0000
Message-ID: <207359.rc1059641887@nixpkgs.nixlore.dev>
In-Reply-To: <207359.patch.17ea94881f78@nixpkgs.nixlore.dev>
References: <207359@nixpkgs.nixlore.dev> <207359.patch.17ea94881f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207359#discussion_r1059641887
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -62,13 +62,18 @@ let
>    ]
>    ++ nativeBuildInputs;
>  
> +  passthru' = {
> +    updateScript = ../../../../maintainers/scripts/update-octave-packages;
> +  }
> +  ++ passthru;

I have never seen such a syntax for attribute sets.. Could you explain a bit what happens here? Perhaps in a Nix comment..
