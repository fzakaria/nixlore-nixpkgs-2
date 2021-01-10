From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sortedcollections: 1.2.1 -> 1.2.3
Date: Sun, 10 Jan 2021 14:57:53 +0000
Message-ID: <108572.rc554579176@nixpkgs.nixlore.dev>
In-Reply-To: <108572.rc552571544@nixpkgs.nixlore.dev>
References: <108572@nixpkgs.nixlore.dev> <108572.rc552571544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108572#discussion_r554579176
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
> @@ -30,7 +30,8 @@ buildPythonApplication rec {
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "tomlkit>=0.5,<0.6" "tomlkit" \
> -      --replace "pendulum>=2.0,<=3.0,!=2.0.5,!=2.1.0" "pendulum"
> +      --replace "pendulum>=2.0,<=3.0,!=2.0.5,!=2.1.0" "pendulum" \

Updated
