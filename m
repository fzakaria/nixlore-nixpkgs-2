From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add input and network service configs
Date: Tue, 06 Dec 2022 15:46:23 +0000
Message-ID: <204653.rc1041143544@nixpkgs.nixlore.dev>
In-Reply-To: <204653.patch.1d61d168a6fe@nixpkgs.nixlore.dev>
References: <204653@nixpkgs.nixlore.dev> <204653.patch.1d61d168a6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204653#discussion_r1041143544
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -120,6 +120,8 @@ in stdenv.mkDerivation rec {
>      # Add extra configuration

This could use some extra explanation, like "$out/etc is hardcoded in the binary".
