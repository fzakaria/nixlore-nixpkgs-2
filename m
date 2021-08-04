From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: unstable-2021-06-11 -> unstable-2021-07-07
Date: Wed, 04 Aug 2021 13:08:50 +0000
Message-ID: <132599.rc682598938@nixpkgs.nixlore.dev>
In-Reply-To: <132599.patch.335632575cef@nixpkgs.nixlore.dev>
References: <132599@nixpkgs.nixlore.dev> <132599.patch.335632575cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132599#discussion_r682598938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -2,28 +2,15 @@
> [...]
> +    rev = "b0b2c80eb63f9b858b71afa772135f434aea192a";
> +    sha256 = "sha256-io+CbZovGjEJjwtmARFH23Djt933ONoHMDoea+i6xFo=";
>    };
>  
> -  # Linux 5.13 support
> -  # The patches break compilation for older kernels
> -  patches = lib.optional (kernel.kernelAtLeast "5.13") [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
