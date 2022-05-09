From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 09:45:55 +0000
Message-ID: <172150.rc867831997@nixpkgs.nixlore.dev>
In-Reply-To: <172150.patch.33c09323d208@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev> <172150.patch.33c09323d208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#discussion_r867831997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace core/helpers.cpp \
>        --replace "@OUT@" $out
> +    # https://github.com/kcat/openal-soft/pull/696

Can we fetchpatch this?
