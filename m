From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Thu, 04 Aug 2022 10:48:46 +0000
Message-ID: <178442.rc937638923@nixpkgs.nixlore.dev>
In-Reply-To: <178442.rc937203325@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.rc937203325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r937638923
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +    libXext
> +    libXpm
> +    libXrandr
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  # Some tests seem to fail with too much (~64?) parallelism

We could but it'll require some testing on ofborg to find a good value ~~and making sense of the check output when all tests are run in parallel will be impossible…~~ I forgot that I already took care of that some time ago, whoops. I'll see what I can do.
