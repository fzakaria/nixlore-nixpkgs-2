From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.lark: Enable more tests
Date: Sat, 30 Jul 2022 13:21:04 +0000
Message-ID: <183950.rc933804837@nixpkgs.nixlore.dev>
In-Reply-To: <183950.patch.1cd88b09ecf0@nixpkgs.nixlore.dev>
References: <183950@nixpkgs.nixlore.dev> <183950.patch.1cd88b09ecf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183950#discussion_r933804837
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/js2py/default.nix b/pkgs/development/python-modules/js2py/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "0.71";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "Js2Py";
> +    sha256 = "0n1k83ww0pr4q6z0h7p8hvy21hcgb96jvgllfbwhvvyf37h3w182";
> +  };
> +

Suggest adding a `pythonImportsCheck`, even though the tests work.
