From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.atomman: 1.4.4 -> 1.4.5
Date: Sun, 04 Sep 2022 08:58:03 +0000
Message-ID: <188085.rc962277315@nixpkgs.nixlore.dev>
In-Reply-To: <188085.patch.6e52d15cc150@nixpkgs.nixlore.dev>
References: <188085@nixpkgs.nixlore.dev> <188085.patch.6e52d15cc150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188085#discussion_r962277315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
> @@ -21,19 +22,27 @@
> [...]
> -    hash = "sha256-iLAB0KMtrTCyGpx+81QfHDPVDhq8OA6CDL/ipVRpyo0=";
> +    hash = "sha256-wXz/uHjXKHVKJu/HoFF2mADSBLp6UGF9ivOp2ZOz/Ys=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-tests.patch";
> +      url = "https://github.com/usnistgov/atomman/pull/9.patch";

Fetching entire unmerged PRs is forbidden due to reproducibility. Please fetch each commit.
