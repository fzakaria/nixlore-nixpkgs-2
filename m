From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.crownstone-cloud: init at 1.4.5, python3Packages.crownstone-uart: init at 2.1.0
Date: Sun, 03 Oct 2021 00:56:30 +0000
Message-ID: <140291.rc720749164@nixpkgs.nixlore.dev>
In-Reply-To: <140291.patch.f0417a33365a@nixpkgs.nixlore.dev>
References: <140291@nixpkgs.nixlore.dev> <140291.patch.f0417a33365a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140291#discussion_r720749164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crownstone-sse/default.nix b/pkgs/development/python-modules/crownstone-sse/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
> +    asynctest
> +    certifi
> +    codecov
> +  ];
> +
> +  # pytestCheckHook and unittest discover don't work at the moment

Does it work if you specify tests/ as an argument?
