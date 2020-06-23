From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 23 Jun 2020 01:54:30 +0000
Message-ID: <91295.rc443917136@nixpkgs.nixlore.dev>
In-Reply-To: <91295.rc443851906@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev> <91295.rc443851906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#discussion_r443917136
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
> @@ -1,4 +1,4 @@
> -#! @bash@/bin/sh
> +#! @bash@/bin/bash -e

No need to, it would have to be checked whether it's running with or without `-e` enabled properly beforehand, and it expands the scope of this PR needlessly.
