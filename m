From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Tue, 25 Jul 2023 01:29:12 +0000
Message-ID: <244706.rc1272902973@nixpkgs.nixlore.dev>
In-Reply-To: <244706.patch.4a0d3f4ef778@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev> <244706.patch.4a0d3f4ef778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#discussion_r1272902973
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -1,3 +1,12 @@
> +let
> +  # Map of images representations to legacy Makefile targets.

```suggestion
  # Map of images representations to Makefile targets; i.e. run
  # `make ${defaultMapImageToTargets imageName}` to get `imageName`
```
