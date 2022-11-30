From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Wed, 30 Nov 2022 16:47:10 +0000
Message-ID: <203391.rc1036212185@nixpkgs.nixlore.dev>
In-Reply-To: <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1036212185
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -38,146 +64,24 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> -  `nsncd`, by setting `services.nscd.enableNsncd` to `true`.
> +## Notable version updates {#sec-release-22.11-version-updates}
>  
> -  The `nscd` daemon provided by glibc, which is currently used by NixOS isn't
> -  very reliable. For example, it's [not fully possible to disable caching
> -  functionality](https://github.com/NixOS/nixpkgs/issues/135888), causing
> -  various issues and failed lookups.
> +- Nix has been upgraded from [v2.8.1 to v2.11.0](https://github.com/NixOS/nix/compare/2.8.1...2.11.0)

We should probably use the same/similar wording for this pattern throughout:

```suggestion
- Nix has been upgraded from v2.8.1 to v2.11.0. For more information, please see [the release notes](https://github.com/NixOS/nix/compare/2.8.1...2.11.0).
```
