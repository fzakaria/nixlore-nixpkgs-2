From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.quart: init at 0.15.1
Date: Sat, 10 Jul 2021 18:34:47 +0000
Message-ID: <129864.rc667371054@nixpkgs.nixlore.dev>
In-Reply-To: <129864@nixpkgs.nixlore.dev>
References: <129864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129864#discussion_r667371054
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, pytest-asyncio
> +, pytest-cov
> +, pytest-sugar
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "quart";
> +  version = "0.15.1";

```suggestion
  version = "0.15.1";
  disabled = pythonOlder "3.7";
```

see https://gitlab.com/pgjones/quart/-/blob/main/setup.py#L7
