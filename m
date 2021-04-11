From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv-4: 4.3.0 -> 4.5.2
Date: Sun, 11 Apr 2021 23:07:21 +0000
Message-ID: <119193.rc611258655@nixpkgs.nixlore.dev>
In-Reply-To: <119193.patch.cab40572d709@nixpkgs.nixlore.dev>
References: <119193@nixpkgs.nixlore.dev> <119193.patch.cab40572d709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119193#discussion_r611258655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -1,91 +1,133 @@
> [...]
> +, enableOpenblas ? true
> +, openblas
> +, blas
> +, lapack
> +, enableContrib ? true
> +
> +, enableCuda ? (config.cudaSupport or false) &&
> +    stdenv.hostPlatform.isx86_64

```suggestion
, enableCuda ? (config.cudaSupport or false) && stdenv.hostPlatform.isx86_64
```
