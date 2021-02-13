From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioambient: init 1.2.3
Date: Sat, 13 Feb 2021 17:50:58 +0000
Message-ID: <112985.rc575693977@nixpkgs.nixlore.dev>
In-Reply-To: <112985.patch.0418f881fefa@nixpkgs.nixlore.dev>
References: <112985@nixpkgs.nixlore.dev> <112985.patch.0418f881fefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112985#discussion_r575693977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioambient/default.nix b/pkgs/development/python-modules/aioambient/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    asynctest
> +    pytest-asyncio
> +    pytest-cov
> +    pytestCheckHook
> +  ];
> +
> +  # Ignore the examples directory as the files are prefixed with test_
> +  pytestFlagsArray = [ "--ignore examples/" ];

We can't use disableTestFiles here?
