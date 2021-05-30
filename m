From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxnet: 1.6.0 -> 1.8.0
Date: Sun, 30 May 2021 03:15:43 +0000
Message-ID: <124329.rc642011519@nixpkgs.nixlore.dev>
In-Reply-To: <124329.patch.f82fac3aba4d@nixpkgs.nixlore.dev>
References: <124329@nixpkgs.nixlore.dev> <124329.patch.f82fac3aba4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124329#discussion_r642011519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -1,50 +1,63 @@
> [...]
> +  # Build against the system version of OpenMP.
>    postPatch = ''
> -    substituteInPlace 3rdparty/mkldnn/tests/CMakeLists.txt \
> -      --replace "/bin/bash" "${bash}/bin/bash"
> -
> -    # Build against the system version of OpenMP.
> -    # https://github.com/apache/incubator-mxnet/pull/12160
>      rm -rf 3rdparty/openmp

```suggestion
    rm -r 3rdparty/openmp
```
