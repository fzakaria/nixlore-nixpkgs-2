From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.withings-api: init at 2.4.0
Date: Sun, 16 Oct 2022 19:53:52 +0000
Message-ID: <196312.rc996487070@nixpkgs.nixlore.dev>
In-Reply-To: <196312.patch.d40e8fe85ca1@nixpkgs.nixlore.dev>
References: <196312@nixpkgs.nixlore.dev> <196312.patch.d40e8fe85ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196312#discussion_r996487070
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/withings-api/default.nix b/pkgs/development/python-modules/withings-api/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    arrow
> +    requests-oauthlib
> +    typing-extensions
> +    pydantic
> +  ];
> +
> +  checkInputs = [
> +    unittestCheckHook

```
Executing unittestCheckPhase

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```

Make sure we also fetch the tests. If they're not in the pypi sdist, then we need to use `fetchFromGitHub`.
