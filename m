From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 460.73.01 -> 460.80
Date: Thu, 13 May 2021 20:33:30 +0000
Message-ID: <122807.rc632086836@nixpkgs.nixlore.dev>
In-Reply-To: <122807.rc632006158@nixpkgs.nixlore.dev>
References: <122807@nixpkgs.nixlore.dev> <122807.rc632006158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122807#discussion_r632086836
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -19,8 +19,10 @@ rec {
>    # Policy: use the highest stable version as the default (on our master).
>    stable = if stdenv.hostPlatform.system == "x86_64-linux"
>      then generic {
> -      version = "460.73.01";
> -      sha256_64bit = "120ymf59l6nipczszf82lrm2p4ihhqyv2pfwwfg9wy96vqcckc8i";
> +      version = "460.80";
> +      persistencedVersion = "460.73.01";

This should have a synchronized version pushed to the GitHub repository within 24 hours usually.
