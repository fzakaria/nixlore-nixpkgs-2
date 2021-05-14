From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brother: 1.0.0 -> 1.0.1
Date: Fri, 14 May 2021 08:09:08 +0000
Message-ID: <122890.rc632360267@nixpkgs.nixlore.dev>
In-Reply-To: <122890.rc632117055@nixpkgs.nixlore.dev>
References: <122890@nixpkgs.nixlore.dev> <122890.rc632117055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122890#discussion_r632360267
X-GitHub-Login: fabaff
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

It doesn't.
