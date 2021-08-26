From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pandas: disable failing test
Date: Thu, 26 Aug 2021 16:28:01 +0000
Message-ID: <135814.rc696792917@nixpkgs.nixlore.dev>
In-Reply-To: <135814.patch.23f7c84dbc81@nixpkgs.nixlore.dev>
References: <135814@nixpkgs.nixlore.dev> <135814.patch.23f7c84dbc81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135814#discussion_r696792917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -105,6 +105,8 @@ buildPythonPackage rec {
>      "test_missing_required_dependency"
>      # AssertionError with 1.2.3
>      "test_from_coo"
> +    # AssertionError with 1.2.3

```suggestion
    # AssertionError with 1.2.4
```
