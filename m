From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceres-solver: 2.0.0 split outputs, build dynamic, default with blas
Date: Mon, 15 Nov 2021 10:27:05 +0000
Message-ID: <139268.rc749189259@nixpkgs.nixlore.dev>
In-Reply-To: <139268.patch.45a92bffbab9@nixpkgs.nixlore.dev>
References: <139268@nixpkgs.nixlore.dev> <139268.patch.45a92bffbab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139268#discussion_r749189259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ceres-solver/default.nix b/pkgs/development/libraries/ceres-solver/default.nix
> @@ -1,10 +1,18 @@
> -{ lib, stdenv
> -, eigen
> +{ lib
> +, stdenv
> +, fetchpatch
>  , fetchurl
> +
> +, blas

```suggestion
, blas
```
