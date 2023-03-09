From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Thu, 09 Mar 2023 04:29:37 +0000
Message-ID: <206472.rc1130413550@nixpkgs.nixlore.dev>
In-Reply-To: <206472.rc1128961997@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.rc1128961997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1130413550
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/decker/default.nix b/pkgs/applications/misc/decker/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    SDL2
> +    SDL2_image
> +    multimarkdown
> +    unixtools.xxd
> +  ];
> +
> +  doCheck = true;
> +

Added the patch. I can't confirm the fix though since I don't have a Mac.
