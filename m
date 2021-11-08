From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Mon, 08 Nov 2021 14:19:09 +0000
Message-ID: <144253.rc744766967@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc744762624@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc744762624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r744766967
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppe/default.nix b/pkgs/development/python-modules/cppe/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    scipy
> +    pandas
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "cppe" ];
> +
> +  # Tests that require "polarizationsolver", which is not available.

Probably yes, I will have a look: https://gitlab.com/reinholdt/polarizationsolver
There is no release for this package, but looks easy otherwise. It is just used for the tests, although and nowhere else.
