From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Sat, 09 Apr 2022 21:39:51 +0000
Message-ID: <167250.rc846683273@nixpkgs.nixlore.dev>
In-Reply-To: <167250.rc842273193@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.rc842273193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r846683273
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/truecrack/default.nix b/pkgs/tools/security/truecrack/default.nix
> @@ -33,6 +33,7 @@ gccStdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "TrueCrack is a brute-force password cracker for TrueCrypt volumes. It works on Linux and it is optimized for Nvidia Cuda technology.";
>      homepage = "https://gitlab.com/kalilinux/packages/truecrack";
> +    broken = cudaSupport;

👍🏻 @ethancedwards8  No problem, I'm only trying to keep track of what works and what doesn't in nixpkgs when it comes to acceleation.

You also can remove yourself from the maintainer list for the package to stop receiving notifications about it
