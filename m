From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rich: init at 8.0.0
Date: Mon, 12 Oct 2020 02:48:31 +0000
Message-ID: <100273.rc503012146@nixpkgs.nixlore.dev>
In-Reply-To: <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev> <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273#discussion_r503012146
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15yz7rcn5cjv233xcvka9vd573pwafl31s6z9ni54r8y4k926l0v";
> +  };
> +
> +  propagatedBuildInputs = [ typing-extensions pygments recommonmark colorama ];
> +
> +  doCheck = false;

If the pypi package does not contain the tests please switch to the GitHub sources.
