From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: default to the modesetting driver
Date: Mon, 27 Feb 2023 20:21:41 +0000
Message-ID: <218437.rc1119269630@nixpkgs.nixlore.dev>
In-Reply-To: <218437.patch.82964d16945b@nixpkgs.nixlore.dev>
References: <218437@nixpkgs.nixlore.dev> <218437.patch.82964d16945b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218437#discussion_r1119269630
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -134,6 +134,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>    [upstream's release notes](https://github.com/iputils/iputils/releases/tag/20221126)
>    for more details and available replacements.
>  
> +- [services.xserver.videoDrivers](options.html#opt-services.xserver.videoDrivers) now defaults to the `modesetting` driver over device-specific ones. The `radeon`, `amdgpu` and `nouveau` drivers are still available, but effectively unmaintained and not recommended for use.

> effectively unmaintained and not recommended for use

Is this your opinion, or is there upstream verbiage along those lines?

(Not that there is anything wrong with it, but if there are, it puts weight behind the statement.)
