From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: init at 2.0.0b5
Date: Sun, 21 Aug 2022 02:03:07 +0000
Message-ID: <187533.rc950774182@nixpkgs.nixlore.dev>
In-Reply-To: <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev> <187533.patch.406d2283ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533#discussion_r950774182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ] ++ lib.optional (pythonOlder "3.7") [
> +    dataclasses
> +  ];
> +
> +  passthru.optional-dependencies.compiler = [
> +    black
> +    jinja2
> +    isort

```suggestion
    jinja2
```
Those are only linters.
