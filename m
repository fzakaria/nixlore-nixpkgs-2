From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysma: init at 0.3.5
Date: Fri, 05 Feb 2021 22:07:10 +0000
Message-ID: <112077.rc571276650@nixpkgs.nixlore.dev>
In-Reply-To: <112077.patch.d8e5f408d5e7@nixpkgs.nixlore.dev>
References: <112077@nixpkgs.nixlore.dev> <112077.patch.d8e5f408d5e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112077#discussion_r571276650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysma/default.nix b/pkgs/development/python-modules/pysma/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
> +    async-timeout
> +    attrs
> +    jmespath
> +  ];
> +
> +  # pypi does not contain tests and GitHub archive not available

We could fetch the commit which bumped the version but I am not sure if this is the right commit.
