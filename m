From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Tue, 11 Aug 2020 10:39:19 +0000
Message-ID: <94930.rc468486511@nixpkgs.nixlore.dev>
In-Reply-To: <94930.rc467461707@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.rc467461707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r468486511
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -5,7 +5,9 @@
>  , blas
>  , lapack
>  , gfortran
> -, lapackSupport ? true }:
> +, suitesparse
> +, lapackSupport ? true
> +, kluSupport ? true }:

Maybe better is make `kluSupport` false when building `scikits-odes`
