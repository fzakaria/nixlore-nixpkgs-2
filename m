From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.airtouch4pyapi: 1.0.5 -> 1.0.8
Date: Sun, 29 Jan 2023 18:57:28 +0000
Message-ID: <213417.rc1090034220@nixpkgs.nixlore.dev>
In-Reply-To: <213417.patch.06a60a56576f@nixpkgs.nixlore.dev>
References: <213417@nixpkgs.nixlore.dev> <213417.patch.06a60a56576f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213417#discussion_r1090034220
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airtouch4pyapi/default.nix b/pkgs/development/python-modules/airtouch4pyapi/default.nix
> @@ -8,27 +8,18 @@
> [...]
> -    sha256 = "17c7fm72p085pg9msvsfdggbskvm12a6jlb5bw1cndrqsqcrxywx";
> +    rev = "v${version}";
> +    hash = "sha256-RiRwebumidn0nijL/e9J74ZYx0DASi1up5BTNxYoGEA=";
>    };
>  
> -  patches = [
> -    # https://github.com/LonePurpleWolf/airtouch4pyapi/pull/10
> -    (fetchpatch {

`fetchpatch` can be removed from the inputs.
