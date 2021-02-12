From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyter-server-proxy: init at 1.5.4
Date: Fri, 12 Feb 2021 03:49:10 +0000
Message-ID: <110907.rc574974824@nixpkgs.nixlore.dev>
In-Reply-To: <110907.rc565133128@nixpkgs.nixlore.dev>
References: <110907@nixpkgs.nixlore.dev> <110907.rc565133128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110907#discussion_r574974824
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpervisor/default.nix b/pkgs/development/python-modules/simpervisor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  checkInputs = [
> +    pytest
> +    pytest-asyncio
> +    aiohttp
> +  ];
> +
> +  checkPhase = ''

`disabledTestFiles`, not `disabledTests`.
