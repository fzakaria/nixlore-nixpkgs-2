From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update win-spice / win-virtio
Date: Thu, 29 Jul 2021 08:18:15 +0000
Message-ID: <131865.rc678930719@nixpkgs.nixlore.dev>
In-Reply-To: <131865.patch.4e992dcdfc0c@nixpkgs.nixlore.dev>
References: <131865@nixpkgs.nixlore.dev> <131865.patch.4e992dcdfc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131865#discussion_r678930719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/driver/win-spice/default.nix b/pkgs/applications/virtualization/driver/win-spice/default.nix
> @@ -2,50 +2,56 @@
> [...]
> +    url = "https://www.spice-space.org/download/windows/vdagent/vdagent-win-0.10.0/vdagent-win-${version_vdagent}-x86.zip";
> +    sha256 = "142c0lqsqry9dclji2225ppclkn13gbjl1j0pzx8fp6hgy4i02c1";
>    };
>  
>    src_vdagent_amd64 = fetchurl {
> -    url = "https://www.spice-space.org/download/windows/vdagent/vdagent-win-0.7.3/vdagent_0_7_3_x64.zip";
> -    sha256 = "0djmvm66jcmcyhhbjppccbai45nqpva7vyvry6w8nyc0fwi1vm9l";
> +    url = "https://www.spice-space.org/download/windows/vdagent/vdagent-win-0.10.0/vdagent-win-${version_vdagent}-x64.zip";

```suggestion
    url = "https://www.spice-space.org/download/windows/vdagent/vdagent-win-${version_vdagent}/vdagent-win-${version_vdagent}-x64.zip";
```
