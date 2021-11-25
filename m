From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Thu, 25 Nov 2021 20:08:56 +0000
Message-ID: <141856.rc757110648@nixpkgs.nixlore.dev>
In-Reply-To: <141856.r816276770@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.r816276770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r757110648
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -409,8 +410,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `retroArchCores` has been removed. This means that using `nixpkgs.config.retroarch` to customize RetroArch cores is not supported anymore. Instead, use package overrides, for example: `retroarch.override { cores = with libretro; [ citra snes9x ]; };`. Also, `retroarchFull` derivation is available for those who want to have all RetroArch cores available.
>  
> -## Other Notable Changes {#sec-release-21.11-notable-changes}
> +- `yarn2nix-moretea.spdxLicense` is now renamed to `yarn2nix-moretea.getLicenseFromSpdxId`,
> +and is now derived from the new `lib.meta.getLicenseFromSpdxId`. The renamed function is only referenced by `yarn2nix-moretea.mkYarnPackage` in Nixpkgs so far.

Same as above.
