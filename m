From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Tue, 29 Nov 2022 09:05:06 +0000
Message-ID: <160802.rc1034473732@nixpkgs.nixlore.dev>
In-Reply-To: <160802.patch.472b1d40db0d@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.patch.472b1d40db0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1034473732
X-GitHub-Login: YisuiDenghua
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

```suggestion
    hostCpuTargets = qemuTargets;
    numaSupport = false;
```
