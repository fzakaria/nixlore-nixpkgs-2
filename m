From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.datadiff: 1.1.6 -> 2.0.0
Date: Thu, 02 Jun 2022 12:10:46 +0000
Message-ID: <174018.rc887879604@nixpkgs.nixlore.dev>
In-Reply-To: <174018.rc878914572@nixpkgs.nixlore.dev>
References: <174018@nixpkgs.nixlore.dev> <174018.rc878914572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174018#discussion_r887879604
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datadiff/default.nix b/pkgs/development/python-modules/datadiff/default.nix
> @@ -2,24 +2,35 @@
> [...]
> +    hash = "sha256-VASUQKiW3lJH7i57eqVCX5OayDLDftshAfjTA26Jyqg=";
>    };
>  
> -  buildInputs = [ nose ];
> +  checkInputs = [
> +    nose
> +    six
> +  ];

Good to know. Thanks for the hint.

Actually the tests are no part of the releases available on PyPI and upstream pretty much abandoned it.
