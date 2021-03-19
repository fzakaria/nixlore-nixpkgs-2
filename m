From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: 1.1.46.916.g416cacf1 -> 1.1.55.494.gca75f788
Date: Fri, 19 Mar 2021 22:02:22 +0000
Message-ID: <116805.rc597996850@nixpkgs.nixlore.dev>
In-Reply-To: <116805.rc597519130@nixpkgs.nixlore.dev>
References: <116805@nixpkgs.nixlore.dev> <116805.rc597519130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116805#discussion_r597996850
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -78,11 +79,10 @@ stdenv.mkDerivation {
> [...]
> +    sha512 = "5d61a2d5b26be651620ab5d18d3a204d8d7b09dcec8a733ddc176c44cb43e9176c4350933ebe4498b065ba219113f3226c13bea9659da738fe635f41d01db303";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ squashfsTools ];
> +  nativeBuildInputs = [ makeWrapper squashfsTools ];
>  
>    dontStrip = true;

Oops, I just realized you commented on line 87, not 84-85... That's a great question re `dontStrip`. That decision was before my time... Perhaps one of the maintainers would know?
