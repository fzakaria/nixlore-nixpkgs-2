From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif.
Date: Sat, 14 Aug 2021 21:45:56 +0000
Message-ID: <134067.rc688995405@nixpkgs.nixlore.dev>
In-Reply-To: <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev> <134067.patch.91a60cfdbf77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067#discussion_r688995405
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    configurePhase = ''
> +        ./configure --enable-grace-home=$out \
> +                    --prefix=$out \
> +                    --disable-debug \
> +                    --with-bundled-t1lib=yes
> +    '';
> +
> +    buildPhase = ''

Overriding buildPhase is not necessary
