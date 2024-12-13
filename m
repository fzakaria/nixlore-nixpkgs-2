From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-lolcat: init at 1.4
Date: Fri, 13 Dec 2024 19:01:07 +0000
Message-ID: <225482.rc1884363689@nixpkgs.nixlore.dev>
In-Reply-To: <225482.patch.3d08a3ca48f3@nixpkgs.nixlore.dev>
References: <225482@nixpkgs.nixlore.dev> <225482.patch.3d08a3ca48f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225482#discussion_r1884363689
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/c-lolcat/default.nix b/pkgs/tools/misc/c-lolcat/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "+Lx6ph77Yzl4BJLgV4SE8jLe757YMCotEOiLAwgK3XM=";
> +  };
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    make DESTDIR=$out/bin install
> +  '';
> +
> +  meta = with lib; {

Can we add a `meta.mainProgram`, too?
