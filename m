From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flopoco: init at 4.1.3
Date: Fri, 25 Nov 2022 17:50:38 +0000
Message-ID: <200459.rc1032628875@nixpkgs.nixlore.dev>
In-Reply-To: <200459.rc1032601120@nixpkgs.nixlore.dev>
References: <200459@nixpkgs.nixlore.dev> <200459.rc1032601120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200459#discussion_r1032628875
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/flopoco/default.nix b/pkgs/applications/science/electronics/flopoco/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    mpfr
> +    scalp
> +    sollya
> +    wcpg
> +  ];
> +
> +  installPhase = ''
> +    ./flopoco BuildAutocomplete

Done.
