From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Wed, 09 Sep 2020 18:43:56 +0000
Message-ID: <97465.rc485835940@nixpkgs.nixlore.dev>
In-Reply-To: <97465.patch.547b38233643@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev> <97465.patch.547b38233643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#discussion_r485835940
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -1,5 +1,18 @@
> [...]
> +, fetchurl
> +, coreutils
> +, bash
> +, btrfs-progs
> +, openssh
> +, perl
> +, perlPackages
> +, utillinux

```suggestion
```
This is no longer used.
