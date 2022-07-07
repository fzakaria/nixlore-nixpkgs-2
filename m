From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.scipy: 1.8.0 -> 1.9.0rc2
Date: Thu, 07 Jul 2022 22:10:01 +0000
Message-ID: <180243.rc916317125@nixpkgs.nixlore.dev>
In-Reply-To: <180243.patch.f24a037dae8b@nixpkgs.nixlore.dev>
References: <180243@nixpkgs.nixlore.dev> <180243.patch.f24a037dae8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180243#discussion_r916317125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproject-metadata/default.nix b/pkgs/development/python-modules/pyproject-metadata/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    tomli
> +  ];
> +
> +  # Many broken tests, and missing test files

How about fetching from https://github.com/FFY00/python-pyproject-metadata?
