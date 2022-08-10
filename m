From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Wed, 10 Aug 2022 21:00:14 +0000
Message-ID: <185879.rc942902140@nixpkgs.nixlore.dev>
In-Reply-To: <185879.patch.70749cfe6568@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev> <185879.patch.70749cfe6568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#discussion_r942902140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/galois/default.nix b/pkgs/development/python-modules/galois/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +    numba
> +    typing-extensions
> +  ];
> +
> +  checkInputs = [
> +    pytest

```suggestion
```

The `pytestCheckHook` already takes care of passing pytest here.
