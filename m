From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.dparse, python310Packages.dparse2: Enable more tests
Date: Sun, 07 Aug 2022 20:57:52 +0000
Message-ID: <183086.rc939721487@nixpkgs.nixlore.dev>
In-Reply-To: <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev> <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086#discussion_r939721487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pypi/default.nix b/pkgs/development/python-modules/pytest-pypi/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    distlib
> +    requests
> +  ];
> +
> +  # Doesn't include any tests

https://github.com/pypa/pipenv/tree/main/tests ?
