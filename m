From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk[8, 11, 16]: add zulu javaFx on darwin
Date: Wed, 01 Dec 2021 08:40:02 +0000
Message-ID: <147275.rc759962360@nixpkgs.nixlore.dev>
In-Reply-To: <147275.rc757448480@nixpkgs.nixlore.dev>
References: <147275@nixpkgs.nixlore.dev> <147275.rc757448480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147275#discussion_r759962360
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/darwin/11.nix b/pkgs/development/compilers/openjdk/darwin/11.nix
> @@ -7,29 +13,35 @@ let
> [...]
> +      else "066whglrxx81c95grv2kxdbvyh32728ixhml2v44ildh549n4lhc";
>      };
>    }."${stdenv.hostPlatform.system}";
>  
>    jce-policies = fetchurl {
>      # Ugh, unversioned URLs... I hope this doesn't change often enough to cause pain before we move to a Darwin source build of OpenJDK!
> -    url    = "http://cdn.azul.com/zcek/bin/ZuluJCEPolicies.zip";
> +    url = "http://cdn.azul.com/zcek/bin/ZuluJCEPolicies.zip";

Indeed. Added and pushed, thanks.
