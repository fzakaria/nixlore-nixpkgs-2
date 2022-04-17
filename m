From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: allow overriding package in module
Date: Sun, 17 Apr 2022 10:56:59 +0000
Message-ID: <168141.rc851738715@nixpkgs.nixlore.dev>
In-Reply-To: <168141.rc851683221@nixpkgs.nixlore.dev>
References: <168141@nixpkgs.nixlore.dev> <168141.rc851683221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168141#discussion_r851738715
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -642,6 +642,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `services.xserver.desktopManager.xfce` now includes Xfce's screen locker, `xfce4-screensaver`.
>  
> +- The `radarr` service has a new option `package` to override the default package of Radarr.

The `package` attribute is pretty common in modules? I'm not inventing new anything here...

Many people (myself included) think overlays are to be avoided as much as possible for various reasons, see e.g.
https://discourse.nixos.org/t/what-are-overlays/14680/9
https://zimbatm.com/notes/1000-instances-of-nixpkgs

Of course I don't mind removing it from the release notes if you want :slightly_smiling_face:
