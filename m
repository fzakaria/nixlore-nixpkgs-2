From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 27 Jul 2022 22:01:37 +0000
Message-ID: <183099.rc931617087@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.1a941b4b5f49@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.1a941b4b5f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r931617087
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbsio/default.nix b/pkgs/development/libraries/libusbsio/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://www.nxp.com/downloads/en/libraries/libusbsio-2.1.11-src.zip";
> +    sha256 = "sha256-qgoeaGWTWdTk5XpJwoauckEQlqB9lp5x2+TN09vQttI=";
> +  };
> +
> +  postPatch = ''
> +    rm -r bin/*

:+1: great habit
