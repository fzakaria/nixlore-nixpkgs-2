From: "MaxGabriel" <MaxGabriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Tue, 29 Nov 2022 01:07:17 +0000
Message-ID: <203499.rc1034201316@nixpkgs.nixlore.dev>
In-Reply-To: <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034201316
X-GitHub-Login: MaxGabriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -463,4 +463,59 @@ rec {
>    allowInconsistentDependencies = overrideCabal (drv: {
>      allowInconsistentDependencies = true;
>    });
> +
> +  # The motivation for this utility is for use for CI builds in order to avoid a

`for use for CI builds` sounds a bit awkward
