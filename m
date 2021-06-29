From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Install udev-rules file
Date: Tue, 29 Jun 2021 03:16:17 +0000
Message-ID: <128205.rc660250109@nixpkgs.nixlore.dev>
In-Reply-To: <128205.patch.b7a2309786b7@nixpkgs.nixlore.dev>
References: <128205@nixpkgs.nixlore.dev> <128205.patch.b7a2309786b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128205#discussion_r660250109
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -16,6 +16,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [ucarp](https://download.pureftpd.org/pub/ucarp/README), an userspace implementation of the Common Address Redundancy Protocol (CARP). Available as [networking.ucarp](options.html#opt-networking.ucarp.enable).
>  
> +- [programs.flashrom.enable](options.html#opt-programs.flashrom.enable) Installs flashrom and configures udev rules.

```suggestion
- Users of flashrom should migrate to [programs.flashrom.enable](options.html#opt-programs.flashrom.enable) and add themselves to the `flashrom` group to be able to access devices supported by flashrom.
```
