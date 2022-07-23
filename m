From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slop: add missing libSM dependency
Date: Sat, 23 Jul 2022 13:44:35 +0000
Message-ID: <182506.rc928125422@nixpkgs.nixlore.dev>
In-Reply-To: <182506.rc928046761@nixpkgs.nixlore.dev>
References: <182506@nixpkgs.nixlore.dev> <182506.rc928046761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182506#discussion_r928125422
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/slop/default.nix b/pkgs/tools/misc/slop/default.nix
> @@ -14,17 +25,28 @@ stdenv.mkDerivation rec {
> [...]
> +    libGLU
> +    libGL
> +    libX11
> +    libXext
> +    libXrender
> +    icu
> +    libSM
> +  ];

I removed it because the build went totally fine without it, does that seem right?
