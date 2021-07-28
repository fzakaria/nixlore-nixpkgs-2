From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylev: 1.3.0 -> 1.4.0
Date: Wed, 28 Jul 2021 05:26:34 +0000
Message-ID: <130136.rc677983292@nixpkgs.nixlore.dev>
In-Reply-To: <130136.rc669170933@nixpkgs.nixlore.dev>
References: <130136@nixpkgs.nixlore.dev> <130136.rc669170933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130136#discussion_r677983292
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylev/default.nix b/pkgs/development/python-modules/pylev/default.nix
> @@ -1,23 +1,36 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [ "tests.py" ];
> +
> +  disabledTests = [
> +    # Fixture not present
> +    "test_fn"
> +  ];

you can also use `python.interpreter`
