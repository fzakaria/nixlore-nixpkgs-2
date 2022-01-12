From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Wed, 12 Jan 2022 12:29:21 +0000
Message-ID: <133431.rc783029821@nixpkgs.nixlore.dev>
In-Reply-To: <133431.patch.1077a6e040b4@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.patch.1077a6e040b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r783029821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -227,7 +227,7 @@ done
>  mkdir -p /lib
>  ln -s @modulesClosure@/lib/modules /lib/modules
>  ln -s @modulesClosure@/lib/firmware /lib/firmware
> -echo @extraUtils@/bin/modprobe > /proc/sys/kernel/modprobe
> +echo @extraUtils@/bin/modprobe-kernel > /proc/sys/kernel/modprobe

```suggestion
# see comment in stage-1.nix for explanation 
echo @extraUtils@/bin/modprobe-kernel > /proc/sys/kernel/modprobe
```
