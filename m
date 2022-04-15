From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Fri, 15 Apr 2022 13:57:20 +0000
Message-ID: <168787.rc851284590@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r851284590
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +        systemd # (systemd-analyze)
> +        acpica-tools
> +        drm_info
> +        mesa-demos
> +        memtester
> +        sysstat # (iostat)
> +        cpuid
> +        util-linuxMinimal # (rfkill)

I've used `util-linuxMinimal` instead of `util-linux` to copy similar code in inxi. Not sure what best practice is
