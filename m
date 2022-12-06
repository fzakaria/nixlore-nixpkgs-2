From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: add chapter on VA-API
Date: Tue, 06 Dec 2022 14:42:14 +0000
Message-ID: <204785.rc1041064720@nixpkgs.nixlore.dev>
In-Reply-To: <204785.patch.7df3e9ec5b1e@nixpkgs.nixlore.dev>
References: <204785@nixpkgs.nixlore.dev> <204785.patch.7df3e9ec5b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204785#discussion_r1041064720
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -159,6 +159,40 @@ environment.variables.VK_ICD_FILENAMES =
> [...]
> +
> +```ShellSession
> +$ nix-shell -p libva-utils --run vainfo
> +```
> +
> +### Intel {#sec-gpu-accel-va-api-intel}
> +
> +Modern Intel GPUs use the iHD driver, which can be installed with:

This is what nixos-hardware enables for your interest: https://github.com/NixOS/nixos-hardware/blob/master/common/gpu/intel.nix

I wonder if we could also suggest to pull a hardware profile?
