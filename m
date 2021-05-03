From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: make sure all Haskell files are present
Date: Mon, 03 May 2021 06:20:19 +0000
Message-ID: <121567.rc624894558@nixpkgs.nixlore.dev>
In-Reply-To: <121567.patch.d48f259ec7e4@nixpkgs.nixlore.dev>
References: <121567@nixpkgs.nixlore.dev> <121567.patch.d48f259ec7e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121567#discussion_r624894558
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -79,9 +79,12 @@
> [...]
> -/pkgs/development/haskell-modules  @cdepillabout @sternenseemann @maralorn
> -/pkgs/test/haskell                 @cdepillabout @sternenseemann @maralorn
> +/doc/languages-frameworks/haskell.section.md  @cdepillabout @sternenseemann @maralorn
> +/maintainers/scripts/haskell                  @cdepillabout @sternenseemann @maralorn
> +/pkgs/development/compilers/ghc               @cdepillabout @sternenseemann @maralorn
> +/pkgs/development/haskell-modules             @cdepillabout @sternenseemann @maralorn
> +/pkgs/test/haskell                            @cdepillabout @sternenseemann @maralorn
> +/pkgs/top-level/haskell-packages.nix          @cdepillabout @sternenseemann @maralorn

The things that have been added are:

- `/doc/languages-frameworks/haskell.section.md`
- `/maintainers/scripts/haskell` (which was added in https://github.com/NixOS/nixpkgs/pull/121391)
- `/pkgs/top-level/haskell-packages.nix`

@sternenseemann @maralorn If either of you guys don't want to be in this list, let me know and I'll edit this PR.
