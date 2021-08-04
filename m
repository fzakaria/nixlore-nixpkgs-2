From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 17:29:53 +0000
Message-ID: <132617.rc682819586@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682819586
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -0,0 +1,60 @@
> +{ writeTextFile, writeScript, system }:
> +
> +# A special kind of derivation that is only meant to be consumed by the
> +# nix-shell. This differs from the traditional `mkShell` in that it is
> +# ultra minimalist in dependencies.
> +# It does not come with traditional stdenv (i.e. coreutils).
> +# Its only dependency is essentially bash.

This can be simplified a lot. There's no point beyond ultra and nothing is smaller than minimal.

It's better to describe the few things it does do.
