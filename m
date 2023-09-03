From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Add VM image and server support for QEMU VMs
Date: Sun, 03 Sep 2023 03:53:50 +0000
Message-ID: <244093.rc1314090321@nixpkgs.nixlore.dev>
In-Reply-To: <244093.patch.efd1605be6a1@nixpkgs.nixlore.dev>
References: <244093@nixpkgs.nixlore.dev> <244093.patch.efd1605be6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244093#discussion_r1314090321
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image-inner.nix b/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image-inner.nix
> @@ -0,0 +1,95 @@
> +# Edit this configuration file to define what should be installed on
> +# your system.  Help is available in the configuration.nix(5) man page
> +# and in the NixOS manual (accessible by running ‘nixos-help’).

Would you mind removing the comments below. I believe it should be enough with the reference to `configuration.nix(5)`
