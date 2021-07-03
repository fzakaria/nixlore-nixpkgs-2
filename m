From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/doc: convert Chapter 7, 9, 10, 11, 12, 14, 15, 48 to CommonMark
Date: Sat, 03 Jul 2021 16:34:25 +0000
Message-ID: <129121.rc663383920@nixpkgs.nixlore.dev>
In-Reply-To: <129121.patch.2d466c7adc2d@nixpkgs.nixlore.dev>
References: <129121@nixpkgs.nixlore.dev> <129121.patch.2d466c7adc2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129121#discussion_r663383920
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -0,0 +1,204 @@
> [...]
> +package. Adding the amdvlk package to
> +[`hardware.opengl.extraPackages`](options.html#opt-hardware.opengl.extraPackages)
> +makes amdvlk the default driver and hides radv and lavapipe from the device list.
> +A specific driver can be forced as follows:
> +
> +```nix
> +hardware.opengl.extraPackages = [
> +         pkgs.amdvlk

Indentation is off here.
