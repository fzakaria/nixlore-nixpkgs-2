From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Thu, 27 Apr 2023 10:13:00 +0000
Message-ID: <226145.rc1178939062@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.e7791218dcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1178939062
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -18,6 +18,9 @@
>  , buildPackages ? {}
>  , libcxx ? null
>  , grossHackForStagingNext ? false
> +# It is sometimes useful to expose naked binaries in the standard "wrapped" format.
> +# For UEFI for example.
> +, dontWrap ? false

This is totally gross.

:-1:
