From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `/usr` neededForBoot entry to 21.11 release notes
Date: Fri, 28 Jan 2022 06:08:40 +0000
Message-ID: <147825.rc794225787@nixpkgs.nixlore.dev>
In-Reply-To: <147825.rc758298308@nixpkgs.nixlore.dev>
References: <147825@nixpkgs.nixlore.dev> <147825.rc758298308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147825#discussion_r794225787
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -415,6 +415,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - `retroArchCores` has been removed. This means that using `nixpkgs.config.retroarch` to customize RetroArch cores is not supported anymore. Instead, use package overrides, for example: `retroarch.override { cores = with libretro; [ citra snes9x ]; };`. Also, `retroarchFull` derivation is available for those who want to have all RetroArch cores available.
> 
> +- `/usr` will always be mounted in the initial ramdisk. See the `fileSystems.<name>.neededForBoot` option.

Some explanation added.
