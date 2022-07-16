From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: remove hardcoded hash of 21.11's `x86_64-linux.stdenv`
Date: Sat, 16 Jul 2022 03:54:40 +0000
Message-ID: <171223.rc922623611@nixpkgs.nixlore.dev>
In-Reply-To: <171223.rc862781629@nixpkgs.nixlore.dev>
References: <171223@nixpkgs.nixlore.dev> <171223.rc862781629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171223#discussion_r922623611
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -22,12 +22,11 @@ let
> [...]
>          url = "https://review.coreboot.org/coreboot";
>          rev = version;
> -        sha256 = "073n8yid3v0l9wgwnrdqrlgzaj9mnhs33a007dgr7xq3z0iw3i52";
> +        sha256 = "sha256-PCum+IvJ136eZQLovUi9u4xTLLs17MkMP5Oc0/2mMY4=";
>          fetchSubmodules = false;
>          leaveDotGit = true;
>          postFetch = ''
> -          patchShebangs $out/util/crossgcc/buildgcc

Addressed [here](https://github.com/NixOS/nixpkgs/pull/171223#pullrequestreview-958985608).
