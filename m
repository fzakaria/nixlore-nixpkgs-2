From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-config.nix: Correctly index package subsets delimited by dots
Date: Fri, 19 Feb 2021 11:59:43 +0000
Message-ID: <113680.rc579134443@nixpkgs.nixlore.dev>
In-Reply-To: <113680@nixpkgs.nixlore.dev>
References: <113680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113680#discussion_r579134443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -15,9 +15,8 @@ stdenv.mkDerivation rec {
>    # getting sourced, not executed:
>    postPatch = ''
>      substituteInPlace direnvrc \
> -      --replace "grep" "${gnugrep}/bin/grep" \

The dir-env commit slipped in by accident.
