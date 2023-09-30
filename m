From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioprometheus: init at unstable-2023-03-14
Date: Sat, 30 Sep 2023 16:29:07 +0000
Message-ID: <258023.rc1341983008@nixpkgs.nixlore.dev>
In-Reply-To: <258023.rc1341452560@nixpkgs.nixlore.dev>
References: <258023@nixpkgs.nixlore.dev> <258023.rc1341452560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258023#discussion_r1341983008
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioprometheus/default.nix b/pkgs/development/python-modules/aioprometheus/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    aiohttp
> +    starlette
> +    quart
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    asynctest

Sounds great and tests are not failing on HEAD. Fixed
