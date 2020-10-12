From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.perfplot: 0.5.0 -> 0.8.4, fix build by packaging new dependencies
Date: Mon, 12 Oct 2020 17:14:48 +0000
Message-ID: <100168.rc503429966@nixpkgs.nixlore.dev>
In-Reply-To: <100168.rc502854555@nixpkgs.nixlore.dev>
References: <100168@nixpkgs.nixlore.dev> <100168.rc502854555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100168#discussion_r503429966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dufte/default.nix b/pkgs/development/python-modules/dufte/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    matplotlib
> +    numpy
> +  ];

see https://github.com/rytilahti/python-miio/pull/828 as an example
