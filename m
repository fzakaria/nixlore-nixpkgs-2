From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 460.27.04 -> 465.27
Date: Fri, 30 Apr 2021 12:36:05 +0000
Message-ID: <121166.rc623842567@nixpkgs.nixlore.dev>
In-Reply-To: <121166.patch.ebb59d3b1171@nixpkgs.nixlore.dev>
References: <121166@nixpkgs.nixlore.dev> <121166.patch.ebb59d3b1171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121166#discussion_r623842567
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -28,10 +28,10 @@ rec {
>    # Policy: use the highest stable version as the default (on our master).
>    stable = if stdenv.hostPlatform.system == "x86_64-linux"
>      then generic {
> -      version = "460.73.01";
> -      sha256_64bit = "120ymf59l6nipczszf82lrm2p4ihhqyv2pfwwfg9wy96vqcckc8i";
> -      settingsSha256 = "08jh7g34p9yxv5fh1cw0r2pjx65ryiv3w2lk1qg0gxn2r7xypkx0";
> -      persistencedSha256 = "040gx4wqp3hxcfb4aba4sl7b01ixr5slhzw0xldwcqlmhpwqphi5";
> +      version = "465.27";

If I looked correctly, 465.27 is from the *New feature branch* and not the *Production branch*. I think that policy for the `stable` derivation is to the production branch.
