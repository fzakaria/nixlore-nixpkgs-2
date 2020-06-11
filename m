From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some pitfalls from the Raspberry Pi 4 specific sd image
Date: Thu, 11 Jun 2020 15:30:17 +0000
Message-ID: <90119.rc438872700@nixpkgs.nixlore.dev>
In-Reply-To: <90119.patch.37e50ca63513@nixpkgs.nixlore.dev>
References: <90119@nixpkgs.nixlore.dev> <90119.patch.37e50ca63513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90119#discussion_r438872700
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh
> @@ -1,5 +1,8 @@
>  #! @bash@/bin/sh -e
>  
> +# This can end up being called disregarding the shebang.

it's probably worth just removing the `-e` above
