From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-armstubs: fix native compilation on armv7l
Date: Mon, 11 Jan 2021 21:43:09 +0000
Message-ID: <108573.rc555358918@nixpkgs.nixlore.dev>
In-Reply-To: <108573.rc552645213@nixpkgs.nixlore.dev>
References: <108573@nixpkgs.nixlore.dev> <108573.rc552645213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108573#discussion_r555358918
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix b/pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix
> @@ -27,10 +27,10 @@ stdenv.mkDerivation {
>      "LD8=${stdenv.cc.targetPrefix}ld"
>      "OBJCOPY8=${stdenv.cc.targetPrefix}objcopy"
>      "OBJDUMP8=${stdenv.cc.targetPrefix}objdump"
> -    "CC=${stdenv.cc.targetPrefix}cc"
> -    "LD=${stdenv.cc.targetPrefix}ld"
> -    "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
> -    "OBJDUMP=${stdenv.cc.targetPrefix}objdump"
> +    "CC7=${stdenv.cc.targetPrefix}cc"

It might, my rpi doesn't boot, but it seems to get beyond the stub. armv7 should have -march=armv7-a
