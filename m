From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sortedcollections: 1.2.1 -> 1.2.3
Date: Sun, 10 Jan 2021 14:58:38 +0000
Message-ID: <108572.rc554579304@nixpkgs.nixlore.dev>
In-Reply-To: <108572.rc552571490@nixpkgs.nixlore.dev>
References: <108572@nixpkgs.nixlore.dev> <108572.rc552571490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108572#discussion_r554579304
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tbm-utils/default.nix b/pkgs/development/python-modules/tbm-utils/default.nix
> @@ -22,9 +22,11 @@ buildPythonPackage rec {
> 
>    # this versioning was done to prevent normal pip users from encountering
>    # issues with package failing to build from source, but nixpkgs is better
> +  # attrs: https://github.com/thebigmunch/tbm-utils/issues/1
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "pendulum>=2.0,<=3.0,!=2.0.5,!=2.1.0" "pendulum>=2.0,<=3.0"
> +      --replace "pendulum>=2.0,<=3.0,!=2.0.5,!=2.1.0" "pendulum>=2.0,<=3.0" \

No longer relevant.
