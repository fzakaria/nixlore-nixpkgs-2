From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: add chapter on VA-API
Date: Tue, 06 Dec 2022 16:10:38 +0000
Message-ID: <204785.rc1041172475@nixpkgs.nixlore.dev>
In-Reply-To: <204785.rc1041064720@nixpkgs.nixlore.dev>
References: <204785@nixpkgs.nixlore.dev> <204785.rc1041064720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204785#discussion_r1041172475
X-GitHub-Login: corngood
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

I wasn't actually aware of nixos-hardware.  It's only mentioned in the install instructions right now (and in nixos-generated-config stderr).

It could impact a lot of things covered in the manual.  Perhaps the best way to improve visibility would be with a commented example in nixos-generate-config?
