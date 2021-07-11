From: "dgliwka" <dgliwka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.quart: init at 0.15.1
Date: Sun, 11 Jul 2021 14:50:24 +0000
Message-ID: <129864.rc667492962@nixpkgs.nixlore.dev>
In-Reply-To: <129864.rc667372249@nixpkgs.nixlore.dev>
References: <129864@nixpkgs.nixlore.dev> <129864.rc667372249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129864#discussion_r667492962
X-GitHub-Login: dgliwka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    mock
> +    hypothesis
> +    pytest
> +    pytest-asyncio
> +    pytest-cov

Added patch to remove coverage part. Thanks for help :).
