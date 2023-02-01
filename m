From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Wed, 01 Feb 2023 18:31:58 +0000
Message-ID: <170664.rc1093590968@nixpkgs.nixlore.dev>
In-Reply-To: <170664.rc860487713@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev> <170664.rc860487713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664#discussion_r1093590968
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/graphql/cohttp.nix b/pkgs/development/ocaml-modules/graphql/cohttp.nix
> @@ -10,7 +10,7 @@ buildDunePackage rec {
>  
>    useDune2 = true;
>  
> -  nativeBuildInputs = [ ocaml-crunch ];
> +  nativeBuildInputs = [ crunch ];

I don't see where is the magic but it seems superfluous https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090083191
