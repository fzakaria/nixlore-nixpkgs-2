From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Wed, 30 Nov 2022 02:17:41 +0000
Message-ID: <203391.rc1035463169@nixpkgs.nixlore.dev>
In-Reply-To: <203391.rc1033548079@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.rc1033548079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1035463169
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -38,133 +79,6 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> -
> -- An image configuration and generator has been added for Linode images, largely based on the present GCE configuration and image.
> -
> -- `hardware.nvidia` has a new option `open` that can be used to opt in the opensource version of NVIDIA kernel driver. Note that the driver's support for GeForce and Workstation GPUs is still alpha quality, see [NVIDIA Releases Open-Source GPU Kernel Modules](https://developer.nvidia.com/blog/nvidia-releases-open-source-gpu-kernel-modules/) for the official announcement.
> -
> -
> -
> -## New Services {#sec-release-22.11-new-services}

Moved to the end, not sure if we want to do this given time constraints. cc @mweinelt
