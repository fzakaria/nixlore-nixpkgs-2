From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py17track: init at 3.2.1
Date: Tue, 29 Jun 2021 22:56:56 +0000
Message-ID: <128564.rc661016991@nixpkgs.nixlore.dev>
In-Reply-To: <128564.patch.6b1254e7d05d@nixpkgs.nixlore.dev>
References: <128564@nixpkgs.nixlore.dev> <128564.patch.6b1254e7d05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128564#discussion_r661016991
X-GitHub-Login: SuperSandro2000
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

```suggestion
      --replace "attrs = ">=19.3,<21.0"" "attrs = ">=19.3"
```
