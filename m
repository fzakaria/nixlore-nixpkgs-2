From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Fri, 30 Jun 2023 12:42:15 +0000
Message-ID: <240183.rc1247819932@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1247819932
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msprime/default.nix b/pkgs/development/python-modules/msprime/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-YAJa2f0w2CenKubnYLbP8HodDhabLB2hAkyw/CPkp6o=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +    cython

```suggestion
    gsl
```
Required to compile C source.
