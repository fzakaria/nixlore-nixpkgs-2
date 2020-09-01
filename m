From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: init at 2.2.53.1
Date: Tue, 01 Sep 2020 13:33:34 +0000
Message-ID: <96882.rc481140495@nixpkgs.nixlore.dev>
In-Reply-To: <96882.patch.041bf6e6ba37@nixpkgs.nixlore.dev>
References: <96882@nixpkgs.nixlore.dev> <96882.patch.041bf6e6ba37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96882#discussion_r481140495
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    # See https://github.com/supermerill/SuperSlicer/issues/432
> +    cmakeFlags = super.cmakeFlags ++ [
> +      "-DSLIC3R_BUILD_TESTS=0"
> +    ];
> +
> +    postInstall = ''
> +    mkdir -p "$out/share/pixmaps/"

I would indent this section two spaces more
