From: "HectorAE" <HectorAE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-blosc: init at 1.0.0
Date: Thu, 14 Jan 2021 20:56:46 +0000
Message-ID: <109326.rc557693909@nixpkgs.nixlore.dev>
In-Reply-To: <109326.rc557042341@nixpkgs.nixlore.dev>
References: <109326@nixpkgs.nixlore.dev> <109326.rc557042341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109326#discussion_r557693909
X-GitHub-Login: HectorAE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hdf5-blosc/default.nix b/pkgs/development/libraries/hdf5-blosc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/pkgconfig
> +    substituteAll ${./blosc_filter.pc.in} $out/lib/pkgconfig/blosc_filter.pc
> +  '';
> +
> +  pkgname = "blosc_filter";

Fixed.
