From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jaeger-client: init 4.6.1
Date: Fri, 03 Sep 2021 13:37:31 +0000
Message-ID: <136533.rc701898131@nixpkgs.nixlore.dev>
In-Reply-To: <136533@nixpkgs.nixlore.dev>
References: <136533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136533#discussion_r701898131
X-GitHub-Login: sikmir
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

What about `pytestCheckHook`?
