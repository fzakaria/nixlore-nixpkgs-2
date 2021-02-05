From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysma: init at 0.3.5
Date: Fri, 05 Feb 2021 22:20:21 +0000
Message-ID: <112077.rc571281875@nixpkgs.nixlore.dev>
In-Reply-To: <112077.rc571276650@nixpkgs.nixlore.dev>
References: <112077@nixpkgs.nixlore.dev> <112077.rc571276650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112077#discussion_r571281875
X-GitHub-Login: fabaff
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

Issue was opened -> https://github.com/kellerza/pysma/issues/48
