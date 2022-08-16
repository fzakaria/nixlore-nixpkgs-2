From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Tue, 16 Aug 2022 13:36:58 +0000
Message-ID: <160802.rc946788842@nixpkgs.nixlore.dev>
In-Reply-To: <160802.patch.472b1d40db0d@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.patch.472b1d40db0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r946788842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/user-static.nix b/pkgs/applications/virtualization/qemu/user-static.nix
> @@ -0,0 +1,47 @@
> [...]
> +    jackSupport = false;
> +    pulseSupport = false;
> +    smbdSupport = false;
> +    seccompSupport = false;
> +    uringSupport = false;
> +    systemSupport = false;
> +    ncursesSupport = false;
> +    hostCpuTargets = qemuTargets;

Maybe we should combine this into a minimal option or package?
