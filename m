From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 16:43:30 +0000
Message-ID: <158486.rc901852120@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc901012352@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc901012352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901852120
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -21,6 +21,20 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `hardware.nvidia` has a new option `open` that can be used to opt in the opensource version of NVIDIA kernel driver. Note that the driver's support for GeForce and Workstation GPUs is still alpha quality, see [NVIDIA Releases Open-Source GPU Kernel Modules](https://developer.nvidia.com/blog/nvidia-releases-open-source-gpu-kernel-modules/) for the official announcement.
>  
> +- As Singularity has renamed to Apptainer to distinguish from an un-renamed fork,
> +  there is now three packages of Singularity/Apptainer:
> +  * `singularity-legacy`: From `hpcng/singularity`, which is the original repo and is now redirected to `apptainer/singularity`. The import path is `github.com/hpcng/singularity`.
> +  * `apptainer`: From `apptainer/apptainer`, which is the new repo after renaming. The import path is `github.com/apptainer/apptainer`
> +  * `singularity-ce`: From `sylabs/singularity`, which is the fork by Sylabs Inc.. The import path is `github.com/sylabs/singularity`

The github description of `apptainer/singularity` says:

> Singularity has been EOL'ed, see Apptainer

Thus there are only two "variants" that are not officially EOL: `apptainer` from apptainer, and `singularity` from sylabs.
Let's just keep those
