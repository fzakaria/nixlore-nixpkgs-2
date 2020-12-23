From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cakelisp: init at 0.1.0
Date: Wed, 23 Dec 2020 07:09:57 +0000
Message-ID: <107439.rc547737801@nixpkgs.nixlore.dev>
In-Reply-To: <107439.patch.805788f40a63@nixpkgs.nixlore.dev>
References: <107439@nixpkgs.nixlore.dev> <107439.patch.805788f40a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107439#discussion_r547737801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cakelisp/default.nix b/pkgs/development/compilers/cakelisp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +        --replace '"/usr/bin/clang++"' '"${clang}/bin/clang++"'
> +  '';
> +
> +  buildPhase = ''jam "-j$NIX_BUILD_CORES"'';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bin/cakelisp $out/bin/

Using install here would be great.
