From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py17track: init at 3.2.1
Date: Sun, 15 Aug 2021 20:50:07 +0000
Message-ID: <128564.rc689141669@nixpkgs.nixlore.dev>
In-Reply-To: <128564.rc661016991@nixpkgs.nixlore.dev>
References: <128564@nixpkgs.nixlore.dev> <128564.rc661016991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128564#discussion_r689141669
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py17track/default.nix b/pkgs/development/python-modules/py17track/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    aresponses
> +    pytest-asyncio
> +    pytestCheckHook
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace ">=19.3,<21.0" ">=19.3,<22.0"

Changed, thanks.
