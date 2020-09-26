From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Sat, 26 Sep 2020 07:47:13 +0000
Message-ID: <98767.rc495428740@nixpkgs.nixlore.dev>
In-Reply-To: <98767.rc495340185@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.rc495340185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r495428740
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-pep8/default.nix b/pkgs/development/python-modules/setuptools-pep8/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    pep8
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "This package exposes the pep8 style guide checker as a sub-command of setup.py";
> +    homepage = "https://pypi.python.org/pypi/setuptools-pep8";
> +    license = licenses.bsd3;
> +    maintainers = with lib.maintainers; [ doronbehar ];

Done.
