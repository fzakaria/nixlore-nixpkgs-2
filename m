From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] nixStable: 2.4 -> 2.3.16
Date: Fri, 26 Nov 2021 19:38:13 +0000
Message-ID: <147511.rc757674174@nixpkgs.nixlore.dev>
In-Reply-To: <147511.patch.e9985da66c1d@nixpkgs.nixlore.dev>
References: <147511@nixpkgs.nixlore.dev> <147511.patch.e9985da66c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147511#discussion_r757674174
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -6,7 +6,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  ## Highlights {#sec-release-21.11-highlights}
>  
> -- Nix has been updated to version 2.4, reference its [release notes](https://discourse.nixos.org/t/nix-2-4-released/15822) for more information on what has changed. The previous version of Nix, 2.3.16, remains available for the time being in the `nix_2_3` package.
> +- Nix version remains at 2.3.16. Nix has not been updated to version 2.4 due to regressions in non-experimental behavior. To upgrade to 2.4, use `nixos-unstable` branch or `nixUnstable`/`nix_2_4` attributes; reference the [release notes](https://discourse.nixos.org/t/nix-2-4-released/15822) for more information on upcoming changes. Provide breakage reports at [https://github.com/NixOS/nix/issues]()

```suggestion
- Nix version remains at 2.3.16. Nix has not been updated to version 2.4 due to regressions in non-experimental behavior. To upgrade to 2.4, use the `nixos-unstable` branch or set the `nix.package` options to either the `nixUnstable` or `nix_2_4` attributes. Read the [release notes](https://discourse.nixos.org/t/nix-2-4-released/15822) for more information on upcoming changes. Please help us improving Nix by providing any breakage reports at [https://github.com/NixOS/nix/issues]()
```

Don't take the whole rewrite as the only way to change this. Main thing to consider is making better structured sentences, *and importantly* to tell which option to set to use Nix 2.4.
