From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sat, 02 Oct 2021 23:46:52 +0000
Message-ID: <140270.rc720743325@nixpkgs.nixlore.dev>
In-Reply-To: <140270.patch.ca714eb1d656@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev> <140270.patch.ca714eb1d656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#discussion_r720743325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -1,6 +1,7 @@
>  { lib, stdenvNoCC, fetchurl, fetchgit,
>    gnumake, patch, zlib, git, bison,
> -  flex, gnat11, curl, perl
> +  flex, gnat11, curl, perl, ncurses,
> +  pkg-config, python3Minimal

```suggestion
, flex, gnat11, curl, perl, ncurses
, pkg-config, python3Minimal
```
