From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioasuswrt: init at 1.3.2
Date: Wed, 27 Jan 2021 16:48:55 +0000
Message-ID: <110587.rc565467181@nixpkgs.nixlore.dev>
In-Reply-To: <110587.patch.da5308523e81@nixpkgs.nixlore.dev>
References: <110587@nixpkgs.nixlore.dev> <110587.patch.da5308523e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110587#discussion_r565467181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioasuswrt/default.nix b/pkgs/development/python-modules/aioasuswrt/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pytest-asyncio
> +    pytest-cov
> +    pytest-mock
> +    pytestCheckHook
> +  ];
> +
> +  # Support for later Python releases, https://github.com/kennedyshead/aioasuswrt/issues/49
> +  doCheck = pythonAtLeast "3.8";

Should we disable the package on earlier versions entirely?
