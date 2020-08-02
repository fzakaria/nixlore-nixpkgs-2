From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.async-upnp-client: init at 0.14.14
Date: Sun, 02 Aug 2020 01:21:06 +0000
Message-ID: <94487.rc464017631@nixpkgs.nixlore.dev>
In-Reply-To: <94487.rc464016697@nixpkgs.nixlore.dev>
References: <94487@nixpkgs.nixlore.dev> <94487.rc464016697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94487#discussion_r464017631
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-upnp-client/default.nix b/pkgs/development/python-modules/async-upnp-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    pytest-asyncio
> +    pytestcov
> +  ];
> +
> +  checkPhase = ''
> +    py.test --cov=async_upnp_client --cov-report=term

Thanks for the feedback regarding cov, I will drop them.
