From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumo: init at 1.8.0
Date: Fri, 19 Mar 2021 16:53:50 +0000
Message-ID: <116849.rc597833328@nixpkgs.nixlore.dev>
In-Reply-To: <116849.rc597751878@nixpkgs.nixlore.dev>
References: <116849@nixpkgs.nixlore.dev> <116849.rc597751878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116849#discussion_r597833328
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sumo/default.nix b/pkgs/applications/science/misc/sumo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    xorg.libXrender
> +    zlib
> +    python3
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  enableParallelBuilding = true;

I removed `enableParallelBuilding`
