From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 04 Mar 2023 01:08:35 +0000
Message-ID: <218265.rc1125186547@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.dd2b27692e8a@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.dd2b27692e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125186547
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -8,10 +8,16 @@
>  { blas
>  , cmake
>  , cudaPackages
> +  # FIXME: cuda means unfree means ofborg won't eval "magma".

```suggestion
  # FIXME: cuda being unfree means ofborg won't eval "magma".
```
