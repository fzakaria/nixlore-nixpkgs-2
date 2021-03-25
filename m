From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: 1.1.46.916.g416cacf1 -> 1.1.55.494.gca75f788
Date: Thu, 25 Mar 2021 08:29:09 +0000
Message-ID: <116805.rc601192773@nixpkgs.nixlore.dev>
In-Reply-To: <116805.rc597519130@nixpkgs.nixlore.dev>
References: <116805@nixpkgs.nixlore.dev> <116805.rc597519130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116805#discussion_r601192773
X-GitHub-Login: SuperSandro2000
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

So we don't need it?

```suggestion
```
