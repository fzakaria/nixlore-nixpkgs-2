From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas: 1.4.4 -> 1.5.2
Date: Sat, 19 Nov 2022 23:32:54 +0000
Message-ID: <201898.rc1027159396@nixpkgs.nixlore.dev>
In-Reply-To: <201898.patch.c89f95070d64@nixpkgs.nixlore.dev>
References: <201898@nixpkgs.nixlore.dev> <201898.patch.c89f95070d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201898#discussion_r1027159396
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -96,6 +96,8 @@ buildPythonPackage rec {
>      # than expected, e.g. on amd64 with FMA or on arm64
>      # https://github.com/pandas-dev/pandas/issues/38921
>      "test_rolling_var_numerical_issues"
> +    # Require mathplotlib

```suggestion
    # requires matplotlib
```
