From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 01 Jul 2022 15:02:43 +0000
Message-ID: <179530.rc912041150@nixpkgs.nixlore.dev>
In-Reply-To: <179530.rc911986982@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev> <179530.rc911986982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#discussion_r912041150
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpretty/default.nix b/pkgs/development/python-modules/httpretty/default.nix
> @@ -31,9 +26,15 @@ buildPythonPackage rec {
> [...]
> +    rednose
> +    pytest
>      # Following not declared in setup.py
> -    nose-randomly requests tornado httplib2 nose-exclude freezegun
> +    freezegun
>    ];
>  
>    checkPhase = ''

I just tried but failed. I don't know how to disable the doctest which requires sphinxcontrib-asciinema which is not packaged.
