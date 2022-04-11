From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Mon, 11 Apr 2022 00:19:05 +0000
Message-ID: <168113.rc846872435@nixpkgs.nixlore.dev>
In-Reply-To: <168113.rc846795998@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev> <168113.rc846795998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#discussion_r846872435
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -29,7 +29,7 @@ let
>      mkIf (stdenv.hostPlatform.isAarch32 ||
>            stdenv.hostPlatform.isAarch64 ||
>            stdenv.hostPlatform.isx86_64 ||
> -          (stdenv.hostPlatform.isPowerPC && stdenv.hostPlatform.is64bit) ||
> +          (stdenv.hostPlatform.isPower32BigEndian && stdenv.hostPlatform.is64bit) ||

Sure.  If #168111 merges we can shorten this even further.
