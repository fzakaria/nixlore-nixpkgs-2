From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Mon, 20 Jun 2022 09:45:36 +0000
Message-ID: <178191.rc901468757@nixpkgs.nixlore.dev>
In-Reply-To: <178191.rc901159715@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.rc901159715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901468757
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -1,4 +1,4 @@
> -#! @bash@/bin/sh -e
> +#! @bash@/bin/bash -e

`@bash@` is obvious already but I think there can be differences in bash's behaviour if invoked as `sh` instead of `bash`, so yeah, that won't hurt.
