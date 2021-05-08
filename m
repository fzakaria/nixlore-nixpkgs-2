From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sqlalchemy: 1.3.23 -> 1.4.13
Date: Sat, 08 May 2021 00:01:53 +0000
Message-ID: <121854.rc628624234@nixpkgs.nixlore.dev>
In-Reply-To: <121854.patch.a8603d184c72@nixpkgs.nixlore.dev>
References: <121854@nixpkgs.nixlore.dev> <121854.patch.a8603d184c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121854#discussion_r628624234
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
> @@ -1,11 +1,31 @@
> [...]
> +    simplejson
> +  ];
> +
> +  pythonImportsCheck = [
> +    "marshmallow"
> +  ];
> +
> +  doCheck = false;

The upstream repo contains [tests](https://github.com/marshmallow-code/marshmallow/tree/dev/tests). We should be able to run them if we fetch from GitHub.
