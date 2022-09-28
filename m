From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.kornia: init at 0.6.7
Date: Wed, 28 Sep 2022 00:26:23 +0000
Message-ID: <193229.rc981833282@nixpkgs.nixlore.dev>
In-Reply-To: <193229.patch.5ce721e0af92@nixpkgs.nixlore.dev>
References: <193229@nixpkgs.nixlore.dev> <193229.patch.5ce721e0af92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193229#discussion_r981833282
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kornia/default.nix b/pkgs/development/python-modules/kornia/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    packaging
> +    pytorch
> +  ];
> +
> +  # pytest.ini is not published to pypi
> +  doCheck = false;

Could you please check if it's possible to execute the [tests](https://github.com/kornia/kornia/tree/master/test) when `fetchFromGitHub` is used to get the source?
