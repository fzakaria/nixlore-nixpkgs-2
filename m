From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 08:47:39 +0000
Message-ID: <208939.rc1061250475@nixpkgs.nixlore.dev>
In-Reply-To: <208939.rc1061062268@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.rc1061062268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1061250475
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/baycomp/default.nix b/pkgs/development/python-modules/baycomp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-xDRywWvXzfSITdTHPdMH5KPacJf+Scg81eiNdRQpI7A=";
> +  };
> +
> +  buildInputs = [ ];
> +  nativeBuildInputs = [ setuptools setuptools_scm];

Thanks, fixed
