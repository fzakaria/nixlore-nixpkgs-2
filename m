From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncpg: disable tests on darwin
Date: Wed, 02 Nov 2022 16:05:38 +0000
Message-ID: <198078.rc1011995244@nixpkgs.nixlore.dev>
In-Reply-To: <198078.patch.b8e37121d4ee@nixpkgs.nixlore.dev>
References: <198078@nixpkgs.nixlore.dev> <198078.patch.b8e37121d4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198078#discussion_r1011995244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncpg/default.nix b/pkgs/development/python-modules/asyncpg/default.nix
> @@ -18,6 +18,9 @@ buildPythonPackage rec {
>      hash = "sha256-d+aEok/uF7o+SHypgtAlntF7rhr2gAb0zyhLI7og6iw=";
>    };
>  
> +  # https://github.com/NixOS/nixpkgs/issues/198495

```suggestion
  # sandboxing issues on aarch64-darwin, see https://github.com/NixOS/nixpkgs/issues/198495
```
