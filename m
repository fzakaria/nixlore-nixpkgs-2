From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] blas/lapack: increase flexibility of wrappers
Date: Fri, 11 Feb 2022 13:47:27 +0000
Message-ID: <158484.rc804664951@nixpkgs.nixlore.dev>
In-Reply-To: <158484.patch.39210e89c2ba@nixpkgs.nixlore.dev>
References: <158484@nixpkgs.nixlore.dev> <158484.patch.39210e89c2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158484#discussion_r804664951
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/lapack/default.nix b/pkgs/build-support/alternatives/lapack/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv
>  , lapack-reference, openblasCompat, openblas

```suggestion
, lapack-reference, openblas
```
Shouldn't be needed here anymore?
