From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Mon, 04 Jul 2022 14:56:06 +0000
Message-ID: <179530.rc913080147@nixpkgs.nixlore.dev>
In-Reply-To: <179530.rc911986982@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev> <179530.rc911986982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#discussion_r913080147
X-GitHub-Login: SuperSandro2000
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

You can probably just delete the files.
