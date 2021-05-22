From: "dgliwka" <dgliwka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hypercorn: init at 0.11.2
Date: Sat, 22 May 2021 01:57:50 +0000
Message-ID: <123905.rc637338355@nixpkgs.nixlore.dev>
In-Reply-To: <123905.rc637298506@nixpkgs.nixlore.dev>
References: <123905@nixpkgs.nixlore.dev> <123905.rc637298506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123905#discussion_r637338355
X-GitHub-Login: dgliwka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pytest
> +    pytest-asyncio
> +    pytest-cov
> +    pytest-sugar
> +    pytest-trio
> +    ];
> +
> +  checkPhase = "pytest";

Done, thank you.
