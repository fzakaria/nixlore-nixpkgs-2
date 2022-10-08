From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spectral-cube: fix dependencies
Date: Sat, 08 Oct 2022 11:42:55 +0000
Message-ID: <194642.rc990631557@nixpkgs.nixlore.dev>
In-Reply-To: <194642.rc990111501@nixpkgs.nixlore.dev>
References: <194642@nixpkgs.nixlore.dev> <194642.rc990111501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194642#discussion_r990631557
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
> @@ -33,9 +33,8 @@ buildPythonPackage rec {
>    # Upstream patch needed for the test to pass
>    patches = [
>      (fetchpatch {
> -      name = "conftest-astropy-3-fix.patch";
> -      url = "https://github.com/astropy/pyregion/pull/136.patch";
> -      sha256 = "13yxjxiqnhjy9gh24hvv6pnwx7qic2mcx3ccr1igjrc3f881d59m";
> +      url = "https://github.com/astropy/pyregion/pull/157.patch";

Fixed with acc3247.
