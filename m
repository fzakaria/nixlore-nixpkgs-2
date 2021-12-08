From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Wed, 08 Dec 2021 12:30:46 +0000
Message-ID: <136762.rc764822961@nixpkgs.nixlore.dev>
In-Reply-To: <136762.rc706410624@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev> <136762.rc706410624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#discussion_r764822961
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/CHOWTapeModel/default.nix b/pkgs/applications/audio/CHOWTapeModel/default.nix
> @@ -1,62 +1,106 @@
> [...]
> +    gcc-unwrapped
>    ];
>  
> -  buildPhase = ''
> -    cd Plugin/
> -    ./build_linux.sh
> -  '';
> +  cmakeFlags = [ "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"

More detailed info [here](https://github.com/NixOS/nixpkgs/pull/136761#discussion_r764816618).
