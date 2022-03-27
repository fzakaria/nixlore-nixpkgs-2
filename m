From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.towncrier: fix run-time import error
Date: Sun, 27 Mar 2022 10:01:56 +0000
Message-ID: <164977.rc835882439@nixpkgs.nixlore.dev>
In-Reply-To: <164977.patch.e730c1a3e0f7@nixpkgs.nixlore.dev>
References: <164977@nixpkgs.nixlore.dev> <164977.patch.e730c1a3e0f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164977#discussion_r835882439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/towncrier/default.nix b/pkgs/development/python-modules/towncrier/default.nix
> @@ -25,6 +26,7 @@ buildPythonPackage rec {
>      incremental
>      jinja2
>      toml
> +    setuptools # ModuleNotFoundError: No module named 'pkg_resources' otherwise

```suggestion
    setuptools
```
