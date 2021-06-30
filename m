From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyfronius: init at 0.5.2
Date: Wed, 30 Jun 2021 06:45:43 +0000
Message-ID: <128552.rc661175597@nixpkgs.nixlore.dev>
In-Reply-To: <128552.rc660154274@nixpkgs.nixlore.dev>
References: <128552@nixpkgs.nixlore.dev> <128552.rc660154274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128552#discussion_r661175597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfronius/default.nix b/pkgs/development/python-modules/pyfronius/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "077h6qh3c3dp6wdd64137m1lwp8v74k1qqi6l5cc0wgrsq8b0m1x";
> +  };
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +  ];
> +
> +  # Project has not published tests yet

> Why not fetchFromGitHub?

no tags

> Also does ha has tests we can enable?

no: https://github.com/home-assistant/core/tree/2021.6.6/tests/components
