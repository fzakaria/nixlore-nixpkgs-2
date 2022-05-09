From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 09:50:24 +0000
Message-ID: <172150.rc867835704@nixpkgs.nixlore.dev>
In-Reply-To: <172150.rc867831997@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev> <172150.rc867831997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#discussion_r867835704
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace core/helpers.cpp \
>        --replace "@OUT@" $out
> +    # https://github.com/kcat/openal-soft/pull/696

Sure, let me do that. For some reason I thought I was going with something different from the PR, but nope, I was probably confused.
