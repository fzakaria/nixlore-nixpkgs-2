From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Sun, 15 Oct 2023 02:48:56 +0000
Message-ID: <256153.rc1359725319@nixpkgs.nixlore.dev>
In-Reply-To: <256153.rc1334903248@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.rc1334903248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1359725319
X-GitHub-Login: lucasew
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

changed to runInMkShell
