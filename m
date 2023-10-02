From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.icontract: 2.6.2 -> 2.6.3
Date: Mon, 02 Oct 2023 09:47:46 +0000
Message-ID: <258554.rc1342485666@nixpkgs.nixlore.dev>
In-Reply-To: <258554.patch.7e0a7221c2c5@nixpkgs.nixlore.dev>
References: <258554@nixpkgs.nixlore.dev> <258554.patch.7e0a7221c2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258554#discussion_r1342485666
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
> @@ -52,12 +52,6 @@ buildPythonPackage rec {
>      "tests/test_mypy_decorators.py"
>    ];
>  
> -  # Upstream adds some plain text files direct to the package's root directory
> -  # https://github.com/Parquery/icontract/blob/master/setup.py#L63
> -  postInstall = ''
> -    rm -f $out/{LICENSE.txt,README.rst,requirements.txt}
> -  '';

Fixed in https://github.com/Parquery/icontract/pull/269.
