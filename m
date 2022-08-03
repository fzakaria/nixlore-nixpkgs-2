From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Wed, 03 Aug 2022 10:25:49 +0000
Message-ID: <182981.rc936498785@nixpkgs.nixlore.dev>
In-Reply-To: <182981.rc936382889@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.rc936382889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r936498785
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    packaging
> +    requests
> +  ] ++ lib.optionals (pythonOlder "3.8") [
> +    cached-property
> +  ];
> +

hm it has a [test-dependency](https://pypi.org/project/requests-wsgi-adapter/) that is not yet in nixpkgs but got it's last release in 2019.
should i also add that to nixpkgs, or add it in here?

any opinion?
