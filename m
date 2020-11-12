From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Thu, 12 Nov 2020 21:53:06 +0000
Message-ID: <103501.rc522449361@nixpkgs.nixlore.dev>
In-Reply-To: <103501.rc522449211@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev> <103501.rc522449211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#discussion_r522449361
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -483,8 +483,9 @@ activatePackage() {
>      # the transition, we do include everything in thatcase.
>      #
>      # TODO(@Ericson2314): Don't special-case native compilation
> -    if [[ ( -z "${strictDeps-}" ||  "$hostOffset" -le -1 ) && -d "$pkg/bin" ]]; then

and maybe we should do the same for /share
