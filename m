From: "vlulla" <vlulla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: 4.0.3 -> 4.0.4
Date: Sat, 27 Feb 2021 15:27:49 +0000
Message-ID: <114515.rc584141453@nixpkgs.nixlore.dev>
In-Reply-To: <114515.rc584094991@nixpkgs.nixlore.dev>
References: <114515@nixpkgs.nixlore.dev> <114515.rc584094991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114515#discussion_r584141453
X-GitHub-Login: vlulla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -12,11 +12,11 @@
>  assert (!blas.isILP64) && (!lapack.isILP64);
>  
>  stdenv.mkDerivation rec {
> -  name = "R-4.0.3";
> +  name = "R-4.0.4";

Sure! Since I'm very new at Nix I just changed minimal stuff and tried to ensure (but not entirely certain) that it didn't break anything.
