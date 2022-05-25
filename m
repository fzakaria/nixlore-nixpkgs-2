From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: rework notable changes
Date: Wed, 25 May 2022 20:49:32 +0000
Message-ID: <174607.rc882104120@nixpkgs.nixlore.dev>
In-Reply-To: <174607.patch.8d9afe3d3bd3@nixpkgs.nixlore.dev>
References: <174607@nixpkgs.nixlore.dev> <174607.patch.8d9afe3d3bd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174607#discussion_r882104120
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -6,57 +6,45 @@
>  
>  In addition to numerous new and upgraded packages, this release has the following highlights:
>  
> -- The `firefox` browser on `x86_64-linux` is now making use of
> -  profile-guided optimization resulting in a much more responsive
> -  browsing experience.
> +- Nix has been updated from 2.3 to 2.8. This brings mainly experimental support
> +  for Flakes, but also marks the nix command as experimental. For more

```suggestion
  for Flakes, but also marks the `nix` command as experimental which now has to be enabled via the configuration explicitly. For more
```
