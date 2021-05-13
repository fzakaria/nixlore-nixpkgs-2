From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brother: 1.0.0 -> 1.0.1
Date: Thu, 13 May 2021 21:30:41 +0000
Message-ID: <122890.rc632117055@nixpkgs.nixlore.dev>
In-Reply-To: <122890.patch.62b327f13920@nixpkgs.nixlore.dev>
References: <122890@nixpkgs.nixlore.dev> <122890.patch.62b327f13920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122890#discussion_r632117055
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother/default.nix b/pkgs/development/python-modules/brother/default.nix
> @@ -5,26 +5,28 @@
> [...]
> +  ];
> +
>    postPatch = ''
> -    substituteInPlace pytest.ini \
> +    substituteInPlace setup.cfg \
>        --replace "--cov --cov-report term-missing " ""
>      substituteInPlace requirements-test.txt \
>        --replace "pytest-cov" ""

Uh, where is this requirements file used? I don't think it makes any sense :smile:
