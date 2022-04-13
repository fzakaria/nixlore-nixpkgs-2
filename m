From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce4: option to disable xfce4-screensaver
Date: Wed, 13 Apr 2022 11:53:59 +0000
Message-ID: <168196.rc849395060@nixpkgs.nixlore.dev>
In-Reply-To: <168196.patch.e76aa74c2824@nixpkgs.nixlore.dev>
References: <168196@nixpkgs.nixlore.dev> <168196.patch.e76aa74c2824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168196#discussion_r849395060
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -642,7 +642,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - xfsprogs was update to version 5.15, which enables inobtcount and bigtime by default on filesystem creation. Support for these features was added in kernel 5.10 and deemed stable in kernel 5.15.
>    If you want to be able to mount XFS filesystems created with this release of xfsprogs on kernel releases older than 5.10, you need to format them with `mkfs.xfs -m bigtime=0 -m inobtcount=0`.
>  
> -- `services.xserver.desktopManager.xfce` now includes Xfce's screen locker, `xfce4-screensaver`.
> +- `services.xserver.desktopManager.xfce` now includes Xfce's screen locker, `xfce4-screensaver` that is enabled by default. You can disable it to use something else by setting `false` to `services.xserver.desktopManager.xfce.enableScreensaver`.

```suggestion
- `services.xserver.desktopManager.xfce` now includes Xfce's screen locker, `xfce4-screensaver` that is enabled by default. You can disable it by setting `false` to [services.xserver.desktopManager.xfce.enableScreensaver](#opt-services.desktopManager.xfce.enableScreensaver).
```
