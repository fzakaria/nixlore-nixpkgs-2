From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Thu, 05 Aug 2021 03:54:38 +0000
Message-ID: <132617.rc683109209@nixpkgs.nixlore.dev>
In-Reply-To: <132617.rc682819586@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.rc682819586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r683109209
X-GitHub-Login: fzakaria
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

Let's move this alongside documentation to follow-up ?
