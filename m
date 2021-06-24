From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 10:55:42 +0000
Message-ID: <127863.rc657842334@nixpkgs.nixlore.dev>
In-Reply-To: <127863.patch.253361059a70@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev> <127863.patch.253361059a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#discussion_r657842334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -3,38 +3,59 @@
> [...]
> -  ];
> -
>    nativeBuildInputs = with python3.pkgs; [
> +    flake8
> +    nose2
> +    pep8-naming
>      setuptools-scm
> +    yapf

Are those checkInputs? We do not need to run linting tests.
