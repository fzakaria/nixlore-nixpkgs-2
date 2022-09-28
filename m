From: "m0rg-dev" <m0rg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysolfc: 2.6.4 -> 2.16.0
Date: Wed, 28 Sep 2022 22:12:30 +0000
Message-ID: <193284.rc982903444@nixpkgs.nixlore.dev>
In-Reply-To: <193284.rc982160089@nixpkgs.nixlore.dev>
References: <193284@nixpkgs.nixlore.dev> <193284.rc982160089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193284#discussion_r982903444
X-GitHub-Login: m0rg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysol_cards/default.nix b/pkgs/development/python-modules/pysol_cards/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.14.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-wI3oV1d7w+7JcMOt08RbNlMWzChErNYIO7Vuox1A6vA=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ six random2 ];

Done.
