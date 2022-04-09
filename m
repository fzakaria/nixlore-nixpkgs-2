From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Sat, 09 Apr 2022 21:24:41 +0000
Message-ID: <167250.rc846682049@nixpkgs.nixlore.dev>
In-Reply-To: <167250.rc842273193@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.rc842273193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r846682049
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/truecrack/default.nix b/pkgs/tools/security/truecrack/default.nix
> @@ -33,6 +33,7 @@ gccStdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "TrueCrack is a brute-force password cracker for TrueCrypt volumes. It works on Linux and it is optimized for Nvidia Cuda technology.";
>      homepage = "https://gitlab.com/kalilinux/packages/truecrack";
> +    broken = cudaSupport;

Just saw this. Thanks for the information. Sorry for not responding earlier. Currently, I'm no longer using NixOS full time, nor am I using Truecrack, so I'm afraid I'm not willing to fix it. I believe building without cuda support works, right? If so, I don't see much of a reason to worry. If someone was using cuda support, I imagine someone would have created an issue.
