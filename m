From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:18:20 +0000
Message-ID: <210685.rc1089815766@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.48286cf066e8@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.48286cf066e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089815766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -12,6 +12,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `nixos-rebuild` now supports an extra `--specialisation` option that can be used to change specialisation for `switch` and `test` commands.
>  
> +- It's now possible to create environments with [Julia](https://julialang.org) and a set of packages using e.g. `julia-bin.withPackages`.
> +
> +

```suggestion

```
