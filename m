From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 13:25:15 +0000
Message-ID: <170756.rc862355577@nixpkgs.nixlore.dev>
In-Reply-To: <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862355577
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -68,28 +72,34 @@ buildPythonPackage rec {
> [...]
>      pytest
> +    pytest-benchmark
>      pytest-mock
>      pytest-xdist
> +    sqlite
>    ];
>  
>    postPatch = ''

postPatch can be removed.
substituteInPlace doesn't replace either of those dependencies
