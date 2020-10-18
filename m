From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] folly: 2019.11.11.00 -> 2020.09.28.00, fix build
Date: Sun, 18 Oct 2020 08:38:59 +0000
Message-ID: <99133.rc507044903@nixpkgs.nixlore.dev>
In-Reply-To: <99133.rc497428481@nixpkgs.nixlore.dev>
References: <99133@nixpkgs.nixlore.dev> <99133.rc497428481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99133#discussion_r507044903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
> @@ -1,18 +1,37 @@
> [...]
> +    sha256 = "1ry2nqfavcbz0jvsqw71105gbxm5hpmdi2k1w155m957jrv3n5vg";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];

On current nixpkgs master [the old version builds](https://hydra.nixos.org/build/128554246) for darwin.
