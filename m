From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Sun, 19 Jun 2022 21:30:15 +0000
Message-ID: <178191.rc901159715@nixpkgs.nixlore.dev>
In-Reply-To: <178191.patch.87763f281409@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.patch.87763f281409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901159715
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -1,4 +1,4 @@
> -#! @bash@/bin/sh -e
> +#! @bash@/bin/bash -e

This uses more bash-isms now so I changed the shebang to be clear. (Stuff like nullglob was already a bash-ish though)
