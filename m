From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] streamlink: 3.2.0 -> 5.0.1; pythonPackages.versioningit: init at 2.0.1
Date: Mon, 03 Oct 2022 21:08:44 +0000
Message-ID: <180910.rc986230467@nixpkgs.nixlore.dev>
In-Reply-To: <180910.patch.453efa3153cc@nixpkgs.nixlore.dev>
References: <180910@nixpkgs.nixlore.dev> <180910.patch.453efa3153cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180910#discussion_r986230467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    importlib-metadata
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    build
> +    pydantic
> +    pytest-cov

```suggestion
```
we don't need that
