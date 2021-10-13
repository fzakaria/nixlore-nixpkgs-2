From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Wed, 13 Oct 2021 19:41:18 +0000
Message-ID: <141400.rc728391289@nixpkgs.nixlore.dev>
In-Reply-To: <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r728391289
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +249,51 @@ rec {
> [...]
>      };
> 
> +  /*
> +   * Similar to writeShellScriptBin and writeScriptBin.
> +   * Writes an executable Shell script to /nix/store/<store path>/bin/<name> and
> +   * checks its syntax with shellcheck and the shell's -n option.
> +   * Automatically includes sane set of shellopts (errexit, nounset, pipefail)
> +   * and handles creation of PATH based on buildInputs

`s/buildInputs/runtimeInputs/`
