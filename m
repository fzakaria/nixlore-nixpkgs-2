From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 07:39:41 +0000
Message-ID: <186975.rc947555818@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc947217812@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc947217812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947555818
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -133,6 +141,7 @@ rec {
>          --tmpdir=$TMPDIR \
>          --override-os ${os} \
>          --override-arch ${arch} \
> +        --override-variant ${variant} \

Done :heavy_check_mark:
