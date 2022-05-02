From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: remove hardcoded hash of 21.11's `x86_64-linux.stdenv`
Date: Mon, 02 May 2022 11:51:39 +0000
Message-ID: <171223.rc862781629@nixpkgs.nixlore.dev>
In-Reply-To: <171223.patch.f18e17b2d2dc@nixpkgs.nixlore.dev>
References: <171223@nixpkgs.nixlore.dev> <171223.patch.f18e17b2d2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171223#discussion_r862781629
X-GitHub-Login: felixsinger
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

The patching is done since we run the the script below, as you can see. So to make sure that the script works correctly, I want to leave this.
