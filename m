From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 23 Jun 2020 00:38:37 +0000
Message-ID: <91295.rc443898093@nixpkgs.nixlore.dev>
In-Reply-To: <91295.rc443851906@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev> <91295.rc443851906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#discussion_r443898093
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
> @@ -1,4 +1,4 @@
> -#! @bash@/bin/sh
> +#! @bash@/bin/bash -e

Ah I saw this, but it must have gotten clobbered when I copied over the extlinux script. Should I go in and fix it in the extlinux script too while I'm at it?
