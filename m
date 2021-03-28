From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytenable: init at 1.2.8
Date: Sun, 28 Mar 2021 19:02:48 +0000
Message-ID: <117898.rc602918082@nixpkgs.nixlore.dev>
In-Reply-To: <117898.patch.8097935ebdf8@nixpkgs.nixlore.dev>
References: <117898@nixpkgs.nixlore.dev> <117898.patch.8097935ebdf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117898#discussion_r602918082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    responses
> +    pytest-datafiles
> +    pytest-vcr
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    # Disable tests that requires a Docker container

```suggestion
    # Disable test that requires a Docker container
```
