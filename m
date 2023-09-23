From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Sat, 23 Sep 2023 01:46:46 +0000
Message-ID: <256153.rc1334903248@nixpkgs.nixlore.dev>
In-Reply-To: <256153@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1334903248
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/mkshellwrapper.section.md b/doc/builders/special/mkshellwrapper.section.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +It's basically like the `--run` flag of `nix-shell`, but using Nix expressions.
> +
> +## Usage {#sec-pkgs-mkShellWrapper-usage}
> +
> +```nix
> +{ pkgs ? import <nixpkgs> { } }:
> +pkgs.mkShellWrapper {

I think there should be a better name for this, when I first saw this PR I thought it was a function to wrap shell's like bash and zsh.


Maybe `runInMkShell`

There's `runInLinuxImage` and `runInLinuxVM` in `vmTools`
