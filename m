From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] skytemple: 1.3.10 -> 1.4.7
Date: Thu, 10 Nov 2022 16:24:07 +0000
Message-ID: <200020.rc1019356410@nixpkgs.nixlore.dev>
In-Reply-To: <200020.rc1016273692@nixpkgs.nixlore.dev>
References: <200020@nixpkgs.nixlore.dev> <200020.rc1016273692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200020#discussion_r1019356410
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
> @@ -62,7 +64,11 @@ buildPythonPackage rec {
> [...]
>      "gql-checker/tests/test_flake8_linter.py"
>      "gql-checker/tests/test_pylama_linter.py"
> -  ];
> +  ];*/
> +
> +  #For some reason, seemingly related to async, or maybe the network interface, checks does not work
> +
> +  doCheck = false;

It indeed was. Thanks.
