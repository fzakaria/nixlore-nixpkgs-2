From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Tue, 11 Apr 2023 19:36:29 +0000
Message-ID: <213816.rc1163244499@nixpkgs.nixlore.dev>
In-Reply-To: <213816.patch.6086d8577737@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev> <213816.patch.6086d8577737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#discussion_r1163244499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -328,6 +328,13 @@ In addition to numerous new and upgraded packages, this release has the followin
>      [headscale's example configuration](https://github.com/juanfont/headscale/blob/main/config-example.yaml)
>      can be directly written as attribute-set in Nix within this option.
>  
> +- The `hardware.video.hidpi.enable` was renamed to `fonts.optimizeForVeryHighDPI` to be consistent with what it actually does.
> +  They disable by default: antialiasing, hinting and LCD filter for subpixel rendering. They can be overridden if you experience problems with font rendering.
> +  On Xorg, the default cursor is upscaled.
> +  Please see the documentation for the new option to decide if you want to keep it enabled.
> +

```suggestion
```
