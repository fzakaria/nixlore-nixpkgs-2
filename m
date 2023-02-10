From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: use vlc phonon backend by default
Date: Fri, 10 Feb 2023 01:41:06 +0000
Message-ID: <215489.rc1102191486@nixpkgs.nixlore.dev>
In-Reply-To: <215489.patch.0b74f9829fe8@nixpkgs.nixlore.dev>
References: <215489@nixpkgs.nixlore.dev> <215489.patch.0b74f9829fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215489#discussion_r1102191486
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -223,6 +223,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `services.fwupd` module now allows arbitrary daemon settings to be configured in a structured manner ([`services.fwupd.daemonSettings`](#opt-services.fwupd.daemonSettings)).
>  
> +- `services.xserver.desktopManager.plasma5.phononBackend` now defaults to vlc according to [upstrean recommendation](https://community.kde.org/Distributions/Packaging_Recommendations#Non-Plasma_packages)

```suggestion
- `services.xserver.desktopManager.plasma5.phononBackend` now defaults to vlc according to [upstream recommendation](https://community.kde.org/Distributions/Packaging_Recommendations#Non-Plasma_packages)
```
