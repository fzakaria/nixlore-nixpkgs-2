From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imread: 0.7.0 -> 0.7.4, python3Packages.mahotas: 1.4.10 -> 1.4.11
Date: Sun, 06 Jun 2021 20:48:51 +0000
Message-ID: <124362.rc646185515@nixpkgs.nixlore.dev>
In-Reply-To: <124362.rc642366909@nixpkgs.nixlore.dev>
References: <124362@nixpkgs.nixlore.dev> <124362.rc642366909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124362#discussion_r646185515
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
> @@ -1,24 +1,30 @@
> [...]
>  
>    # remove this as soon as https://github.com/luispedro/mahotas/issues/97 is fixed
>    patches = [ ./disable-impure-tests.patch ];
>  
> -  propagatedBuildInputs = [ numpy imread pillow scipy ];
> -  checkInputs = [ nose ];
> +  propagatedBuildInputs = [ numpy imread pillow scipy freeimage ];
> +  checkInputs = [ pytest ];

updated PR
