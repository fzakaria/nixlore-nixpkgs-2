From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.cryptography: don't depend on pytest-benchmark
Date: Thu, 27 Apr 2023 11:21:36 +0000
Message-ID: <228439.rc1179006565@nixpkgs.nixlore.dev>
In-Reply-To: <228439.patch.c6355a709ca1@nixpkgs.nixlore.dev>
References: <228439@nixpkgs.nixlore.dev> <228439.patch.c6355a709ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228439#discussion_r1179006565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
> @@ -20,28 +29,52 @@ buildPythonPackage rec {
> [...]
> +
>    meta = with lib; {
> +    changelog = "https://github.com/ionelmc/pytest-benchmark/blob/${src.rev}/CHANGELOG.rst";
>      description = "Pytest fixture for benchmarking code";
>      homepage = "https://github.com/ionelmc/pytest-benchmark";
>      license = licenses.bsd2;
> -    maintainers = with maintainers; [ costrouc ];
> +    maintainers = with maintainers; [ costrouc dotlambda ];

```suggestion
    maintainers = with maintainers; [ dotlambda ];
```
costrouc is MIA most of the time anyway
