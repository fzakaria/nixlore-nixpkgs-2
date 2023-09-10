From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] coreutils: 9.3 -> 9.4
Date: Sun, 10 Sep 2023 06:21:23 +0000
Message-ID: <252165.rc1320701888@nixpkgs.nixlore.dev>
In-Reply-To: <252165.patch.accfb7eb3729@nixpkgs.nixlore.dev>
References: <252165@nixpkgs.nixlore.dev> <252165.patch.accfb7eb3729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252165#discussion_r1320701888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -22,22 +22,13 @@ with lib;
> [...]
>    pname = "coreutils${optionalString (!minimal) "-full"}";
> -  version = "9.0";
> +  version = "9.1";
>  
>    src = fetchurl {
>      url = "mirror://gnu/coreutils/coreutils-${version}.tar.xz";
> -    sha256 = "sha256-zjCs30pBvFuzDdlV6eqnX6IWtOPesIiJ7TJDPHs7l84=";
> +    sha256 = "sha256:08q4b0w7mwfxbqjs712l6wrwl2ijs7k50kssgbryg9wbsw8g98b1";

This branch has gotten all weird.  9.0 -> 9.1 instead of 9.3 -> 9.4 &ndash; and the hash format.
