From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-enter: bind mount /etc/resolv.conf to chroot
Date: Sat, 02 Oct 2021 23:11:16 +0000
Message-ID: <137677.rc720740249@nixpkgs.nixlore.dev>
In-Reply-To: <137677.rc720739401@nixpkgs.nixlore.dev>
References: <137677@nixpkgs.nixlore.dev> <137677.rc720739401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137677#discussion_r720740249
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
> @@ -60,6 +60,34 @@ chmod 0755 "$mountPoint/dev" "$mountPoint/sys"
>  mount --rbind /dev "$mountPoint/dev"
>  mount --rbind /sys "$mountPoint/sys"
>  
> +# modified from https://github.com/archlinux/arch-install-scripts/blob/master/arch-chroot.in#L26

Thanks
