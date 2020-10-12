From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rich: init at 8.0.0
Date: Mon, 12 Oct 2020 09:04:51 +0000
Message-ID: <100273.rc503147411@nixpkgs.nixlore.dev>
In-Reply-To: <100273.rc503012146@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev> <100273.rc503012146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273#discussion_r503147411
X-GitHub-Login: sengaya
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

Switched to GitHub sources. I had to patch `setup.py` though, see 9651c26b434f047cc4b7d3764ae0591ceee2b902.
