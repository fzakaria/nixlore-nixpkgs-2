From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 20.34.17727 -> 21.42.21270
Date: Wed, 27 Oct 2021 13:15:21 +0000
Message-ID: <142688.rc737454175@nixpkgs.nixlore.dev>
In-Reply-To: <142688.rc736930432@nixpkgs.nixlore.dev>
References: <142688@nixpkgs.nixlore.dev> <142688.rc736930432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142688#discussion_r737454175
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/intel-graphics-compiler/default.nix b/pkgs/development/compilers/intel-graphics-compiler/default.nix
> @@ -24,18 +25,25 @@ in
> [...]
>      owner = "intel";
>      repo = "intel-graphics-compiler";
>      rev = "igc-${version}";
> -    sha256 = "1jp3c67ppl1x4pazr5nzy52615cpx0kyckaridhc0fsmrkgilyxq";
> +    sha256 = "G5+dYD8uZDPkRyn1sgXsRngdq4NJndiCJCYTRXyUgTA=";
> +  };
> +
> +  vc_intrinsics_src = fetchFromGitHub {

Fixed
