From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: allow overriding package in module
Date: Sat, 16 Apr 2022 23:53:09 +0000
Message-ID: <168141.rc851683221@nixpkgs.nixlore.dev>
In-Reply-To: <168141@nixpkgs.nixlore.dev>
References: <168141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168141#discussion_r851683221
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -642,6 +642,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `services.xserver.desktopManager.xfce` now includes Xfce's screen locker, `xfce4-screensaver`.
>  
> +- The `radarr` service has a new option `package` to override the default package of Radarr.

I don't think this is noteworthy, given that I'm clueless as to what you would override it with. If you want to use radarr from another channel you might as well go with an overlay.
