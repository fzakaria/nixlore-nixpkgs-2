From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Fri, 08 Jan 2021 08:43:11 +0000
Message-ID: <106031.rc553811084@nixpkgs.nixlore.dev>
In-Reply-To: <106031.patch.7bb6c54b4f85@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev> <106031.patch.7bb6c54b4f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#discussion_r553811084
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -355,6 +355,35 @@ mountFS() {
>  
>      checkFS "$device" "$fsType"
>  
> +    # Optionally expand the filesystem.

```suggestion
    # Optionally expand the partition.
```
