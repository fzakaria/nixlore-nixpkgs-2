From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Tue, 13 Apr 2021 05:32:18 +0000
Message-ID: <119096.rc612140935@nixpkgs.nixlore.dev>
In-Reply-To: <119096.rc612033891@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev> <119096.rc612033891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r612140935
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -1,15 +1,14 @@
> -{ lib, stdenv, fetchurl, autoreconfHook,
> -  gzip, bzip2, pkg-config, flex, check,
> -  pam, coreutils
> +{ lib, stdenv, fetchurl, nixosTests, autoreconfHook,
> +  pkg-config, flex, check, pam, coreutils

i think the closest we have to a code style convention is nixpkgs-fmt , so i used it (for the first time) to format it
