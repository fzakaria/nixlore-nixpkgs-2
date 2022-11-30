From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Wed, 30 Nov 2022 16:48:09 +0000
Message-ID: <203391.rc1036213306@nixpkgs.nixlore.dev>
In-Reply-To: <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1036213306
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -38,146 +64,24 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> -- `emacs` enables native compilation which means:
> -  - emacs packages from nixpkgs, builtin or not, will do native compilation ahead of time so you can enjoy the benefit of native compilation without compiling them on you machine;
> -  - emacs packages from somewhere else, e.g. `package-install`, will do asynchronously deferred native compilation. If you do not want this, maybe to avoid CPU consumption for compilation, you can use `(setq native-comp-deferred-compilation nil)` to disable it while still enjoy the benefit of native compilation for packages from nixpkgs.
> +- OpenSSL now defaults to OpenSSL 3, updated from 1.1.1.
>  
> -- `nixos-generate-config` now generates configurations that can be built in pure
> -  mode. This is achieved by setting the new `nixpkgs.hostPlatform` option.
> +- GNOME has been upgraded to version 43. Please take a look at their [Release Notes](https://release.gnome.org/43/) for details.

```suggestion
- GNOME has been upgraded to version 43. Please see the [release notes](https://release.gnome.org/43/) for more information.
```
