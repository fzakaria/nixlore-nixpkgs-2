From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Mon, 13 Sep 2021 23:14:08 +0000
Message-ID: <128592.rc707781617@nixpkgs.nixlore.dev>
In-Reply-To: <128592.rc660456253@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.rc660456253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r707781617
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  flex, gnat11, curl, perl, binutils,
> +  coreutils
> +}:
> +
> +let
> +  version_coreboot	= "4.14";
> +
> +  # from util/crossgcc/buildgcc

I would like to leave it at the for now and rework it in another step. I created a separate PR #137702.
