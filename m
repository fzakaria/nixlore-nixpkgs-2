From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jaeger-client: init 4.6.1
Date: Fri, 03 Sep 2021 14:28:25 +0000
Message-ID: <136533.rc701935627@nixpkgs.nixlore.dev>
In-Reply-To: <136533.rc701898131@nixpkgs.nixlore.dev>
References: <136533@nixpkgs.nixlore.dev> <136533.rc701898131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136533#discussion_r701935627
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/threadloop/default.nix b/pkgs/development/python-modules/threadloop/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pytest
> +    pytest-cov
> +    twine
> +    zest_releaser
> +    coveralls
> +  ];
> +  checkPhase = ''
> +    pytest

Tests are not working because there are missing dependencies.
