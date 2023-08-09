From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catch2_3 3.3.2 -> 3.4.0
Date: Wed, 09 Aug 2023 16:20:04 +0000
Message-ID: <248096.rc1288854265@nixpkgs.nixlore.dev>
In-Reply-To: <248096.patch.34b66b32990d@nixpkgs.nixlore.dev>
References: <248096@nixpkgs.nixlore.dev> <248096.patch.34b66b32990d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248096#discussion_r1288854265
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "3.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "catchorg";
>      repo = "Catch2";
>      rev = "v${version}";
> -    hash = "sha256-t/4iCrzPeDZNNlgibVqx5rhe+d3lXwm1GmBMDDId0VQ=";
> +    hash = "sha256-EikouBS3VxcxbHGvab0rQzh2Q7oHam7BbniCv7LfrLs=";

I don't have the same hash:
```
error: hash mismatch in fixed-output derivation '/nix/store/kzna5978hkkm0ll7zrazkmw97cmpf08z-source.drv':
         specified: sha256-EikouBS3VxcxbHGvab0rQzh2Q7oHam7BbniCv7LfrLs=
            got:    sha256-DqGGfNjKPW9HFJrX9arFHyNYjB61uoL6NabZatTWrr0=
