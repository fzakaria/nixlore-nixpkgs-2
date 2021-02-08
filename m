From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiorecollect: init 1.0.2
Date: Mon, 08 Feb 2021 15:38:56 +0000
Message-ID: <112199.rc572145526@nixpkgs.nixlore.dev>
In-Reply-To: <112199.patch.6a1e9ef1b98e@nixpkgs.nixlore.dev>
References: <112199@nixpkgs.nixlore.dev> <112199.patch.6a1e9ef1b98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112199#discussion_r572145526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorecollect/default.nix b/pkgs/development/python-modules/aiorecollect/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    freezegun
> +    pytest-asyncio
> +    pytest-cov
> +    pytestCheckHook
> +  ];
> +
> +  # Ignore the examples as they are prefixed with test_
> +  pytestFlagsArray = [ "--ignore examples/" ];

```suggestion
  disabledTestFiles = [ "examples" ];
```

This just got merged recently.
