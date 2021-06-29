From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Tue, 29 Jun 2021 09:46:25 +0000
Message-ID: <128592.rc660456253@nixpkgs.nixlore.dev>
In-Reply-To: <128592.patch.f0b20bad9cb4@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.patch.f0b20bad9cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r660456253
X-GitHub-Login: yu-re-ka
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

I would prefer if we could have an update-script like [this one](https://git.petabyte.dev/petabyteboy/corenix/raw/branch/main/pkgs/coreboot/update.sh)
