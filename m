From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers
Date: Thu, 04 Mar 2021 16:32:15 +0000
Message-ID: <115028.rc587622969@nixpkgs.nixlore.dev>
In-Reply-To: <115028.rc586931069@nixpkgs.nixlore.dev>
References: <115028@nixpkgs.nixlore.dev> <115028.rc586931069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115028#discussion_r587622969
X-GitHub-Login: i077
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

Seems like you're opening a PR against the master branch of your fork. Like you said, you should make a new branch off of master, commit your changes, then open a new PR. You'll have to close this one since it uses the wrong source branch.
