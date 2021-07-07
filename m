From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Wed, 07 Jul 2021 21:28:08 +0000
Message-ID: <128145.rc665717781@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc659191323@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc659191323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r665717781
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "0hhlmh3mc3xg68znsxyhypb5k12vg59yf72qkyw6ahg8zy3qfz2m";
> +  };
> +
> +  disabled = pythonOlder "3.0";
> +
> +  propagatedBuildInputs = [ aiohttp webargs apispec3 jinja2 ];
> +
> +  doCheck = false;

I tried the hook thing before, no success. 0 tests.
I will try the pytestFlagsArray.
