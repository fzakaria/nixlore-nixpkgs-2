From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Fri, 30 Jun 2023 12:42:30 +0000
Message-ID: <240183.rc1247820163@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.646d7c14cfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1247820163
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msprime/default.nix b/pkgs/development/python-modules/msprime/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +    cython
> +  ];
> +
> +  propagatedBuildInputs = [
> +    gsl

```suggestion
```
