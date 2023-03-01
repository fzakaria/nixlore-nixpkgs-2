From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: default to the modesetting driver
Date: Wed, 01 Mar 2023 05:54:02 +0000
Message-ID: <218437.rc1121185429@nixpkgs.nixlore.dev>
In-Reply-To: <218437.rc1119269630@nixpkgs.nixlore.dev>
References: <218437@nixpkgs.nixlore.dev> <218437.rc1119269630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218437#discussion_r1121185429
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -134,6 +134,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>    [upstream's release notes](https://github.com/iputils/iputils/releases/tag/20221126)
>    for more details and available replacements.
>  
> +- [services.xserver.videoDrivers](options.html#opt-services.xserver.videoDrivers) now defaults to the `modesetting` driver over device-specific ones. The `radeon`, `amdgpu` and `nouveau` drivers are still available, but effectively unmaintained and not recommended for use.

> This is the kernel bits, not the DDX.

I see, sorry.
