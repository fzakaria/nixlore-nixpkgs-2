From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: make sure all Haskell files are present
Date: Mon, 03 May 2021 06:18:39 +0000
Message-ID: <121567.rc624894061@nixpkgs.nixlore.dev>
In-Reply-To: <121567.patch.d48f259ec7e4@nixpkgs.nixlore.dev>
References: <121567@nixpkgs.nixlore.dev> <121567.patch.d48f259ec7e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121567#discussion_r624894061
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -50,11 +50,12 @@
> [...]
>    - doc/languages-frameworks/haskell.section.md
> +  - maintainers/scripts/haskell/**/*
>    - pkgs/development/compilers/ghc/**/*
>    - pkgs/development/haskell-modules/**/*
>    - pkgs/development/tools/haskell/**/*
> -  - pkgs/top-level/haskell-packages.nix
>    - pkgs/test/haskell/**/*
> +  - pkgs/top-level/haskell-packages.nix

I just resorted this in alphabetical order.
