From: "CyborgPotato" <CyborgPotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest: fix Python & Darwin
Date: Sat, 25 Feb 2023 15:30:03 +0000
Message-ID: <217897.rc1117938972@nixpkgs.nixlore.dev>
In-Reply-To: <217897.rc1117895673@nixpkgs.nixlore.dev>
References: <217897@nixpkgs.nixlore.dev> <217897.rc1117895673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217897#discussion_r1117938972
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/nest/default.nix b/pkgs/applications/science/biology/nest/default.nix
> @@ -37,24 +40,36 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    buildInputs = [
>      gsl
>      readline
>      libtool # libltdl
> +    boost
> +    findutils

Yes it should thank you for pointing it out, it has now been corrected.
