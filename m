From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Thu, 22 Dec 2022 15:06:26 +0000
Message-ID: <161815.rc1055557628@nixpkgs.nixlore.dev>
In-Reply-To: <161815.r1227814812@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.r1227814812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1055557628
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -39,6 +39,39 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `isPowerPC` predicate, found on `platform` attrsets (`hostPlatform`, `buildPlatform`, `targetPlatform`, etc) has been removed in order to reduce confusion.  The predicate was was defined such that it matches only the 32-bit big-endian members of the POWER/PowerPC family, despite having a name which would imply a broader set of systems.  If you were using this predicate, you can replace `foo.isPowerPC` with `(with foo; isPower && is32bit && isBigEndian)`.
>  
> +- The NixOS module for [Slurm](#opt-services.slurm.enableStools) has been converted to a [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) conforming configuration. All settings related to `slurm.conf`, `cgroups.conf`, and `slurmdbd.conf` are now in [services.slurm.settings](#opt-services.slurm.settings),

This needs to be moved to 23.05 release notes
