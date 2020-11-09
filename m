From: "MajesticMullet" <MajesticMullet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.aioitertools: init at 0.7.0
Date: Mon, 09 Nov 2020 04:35:13 +0000
Message-ID: <95828.rc519548044@nixpkgs.nixlore.dev>
In-Reply-To: <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
References: <95828@nixpkgs.nixlore.dev> <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95828#discussion_r519548044
X-GitHub-Login: MajesticMullet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pythonAtLeast
> +, typing-extensions
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aioitertools";
> +  version = "0.7.0";

```suggestion
  version = "0.7.1";
```
aioitertools has since been updated on [pypi](https://pypi.org/project/aioitertools/)
