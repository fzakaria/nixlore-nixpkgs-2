From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: mesonFlags: specify more targetPrefix'd binaries
Date: Mon, 01 Aug 2022 14:18:17 +0000
Message-ID: <183507.rc934585523@nixpkgs.nixlore.dev>
In-Reply-To: <183507.patch.596a678b7f9e@nixpkgs.nixlore.dev>
References: <183507@nixpkgs.nixlore.dev> <183507.patch.596a678b7f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183507#discussion_r934585523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -29,6 +29,11 @@ python3.pkgs.buildPythonApplication rec {
>      # https://github.com/mesonbuild/meson/pull/6827
>      ./more-env-vars.patch
>  
> +    # Use more binutils variables, so we don't have to define them in stdenv.
> +    # pr has been merged
> +    # https://github.com/mesonbuild/meson/pull/10640
> +    ./more-binutils-vars.patch

why are we not using fetchpatch?
