From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tidalapi: init at 0.7.0
Date: Fri, 13 Jan 2023 19:03:58 +0000
Message-ID: <210219.rc1069890128@nixpkgs.nixlore.dev>
In-Reply-To: <210219.patch.9f5fc1ba37ae@nixpkgs.nixlore.dev>
References: <210219@nixpkgs.nixlore.dev> <210219.patch.9f5fc1ba37ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210219#discussion_r1069890128
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, keyring
> +, pillow
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tidalapi";
> +  version = "0.7.0";

```suggestion
  version = "0.7.0";
  format = "setuptools";
```

Set the format explicitly, we're going to require this in the future.
