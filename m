From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime: 20.34.17727 -> 21.42.21270
Date: Tue, 26 Oct 2021 21:20:00 +0000
Message-ID: <142688.rc736930432@nixpkgs.nixlore.dev>
In-Reply-To: <142688.patch.0eb2ab9fc730@nixpkgs.nixlore.dev>
References: <142688@nixpkgs.nixlore.dev> <142688.patch.0eb2ab9fc730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142688#discussion_r736930432
X-GitHub-Login: SuperSandro2000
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

Please move that into a let in.
