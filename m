From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers
Date: Thu, 04 Mar 2021 16:14:47 +0000
Message-ID: <115028.rc587607317@nixpkgs.nixlore.dev>
In-Reply-To: <115028.rc586931069@nixpkgs.nixlore.dev>
References: <115028@nixpkgs.nixlore.dev> <115028.rc586931069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115028#discussion_r587607317
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -46,7 +60,7 @@ stdenv.mkDerivation rec {
>      rm test/issue990-download-optional-selected.sh
>      rm test/issue877-auto-fetch-package-on-run.sh
>      rm test/issue1037-better-dependency-messages.sh
> -    rm test/issue1040-run-with-ver.sh
> +    # rm test/issue1040-run-with-ver.sh

do I rebase (or make a branch) make changes (force push to self) and submit a modified patch to merge, also taking into account i077 comments below? ... Forgive the dumb question as it must have been asked hundreds of times before. Steps, should I: checkout master, create a branch say D-lang with the changes and commit message; how do i resubmit to this issue number. Or is this the wrong way to think about it? (sorry, nixpkgs dlang breakage finally got me to interact with github, not a bad thing perhaps but (not at all originally intended and) it is new and unplanned (the dub change mod is an old patch I thought to share in the circumstances)). Thanks, will return to later.
