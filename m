From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] extlinux-conf-builder: expose and use base builder command, allow a custom FDT to be specified
Date: Sat, 20 Jun 2020 22:35:42 +0000
Message-ID: <91195.rc443164906@nixpkgs.nixlore.dev>
In-Reply-To: <91195.patch.bd8137aef1a5@nixpkgs.nixlore.dev>
References: <91195@nixpkgs.nixlore.dev> <91195.patch.bd8137aef1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91195#discussion_r443164906
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -6,7 +6,7 @@ export PATH=/empty
>  for i in @path@; do PATH=$PATH:$i/bin; done
> 
>  usage() {
> -    echo "usage: $0 -t <timeout> -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>]" >&2
> +    echo "usage: $0 -t <timeout> -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>] [-d <dtbName>]" >&2

```suggestion
    echo "usage: $0 -t <timeout> -c <path-to-default-configuration> [-d <boot-dir>] [-g <num-generations>] [-n <dtbName>]" >&2
```
