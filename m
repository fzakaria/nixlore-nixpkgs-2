From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/hardware/libinput: enable by default
Date: Fri, 12 May 2023 14:09:56 +0000
Message-ID: <231293.rc1192430669@nixpkgs.nixlore.dev>
In-Reply-To: <231293.patch.9fec1a09bd30@nixpkgs.nixlore.dev>
References: <231293@nixpkgs.nixlore.dev> <231293.patch.9fec1a09bd30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231293#discussion_r1192430669
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -265,6 +265,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [services.xserver.videoDrivers](options.html#opt-services.xserver.videoDrivers) now defaults to the `modesetting` driver over device-specific ones. The `radeon`, `amdgpu` and `nouveau` drivers are still available, but effectively unmaintained and not recommended for use.
>  
> +- [services.xserver.libinput.enable](options.html#opt-services.xserver.libinput.enable) is now set by default, enabling the more actively maintained and consistently behaved input device driver.

Cross-references should only use `#anchor` as link target. Otherwise it will be considered a regular URL and not checked.
