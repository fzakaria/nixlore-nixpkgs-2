From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/append-initrd-secrets: fix shebang
Date: Mon, 15 Nov 2021 10:22:25 +0000
Message-ID: <135556.rc749185499@nixpkgs.nixlore.dev>
In-Reply-To: <135556.rc729256913@nixpkgs.nixlore.dev>
References: <135556@nixpkgs.nixlore.dev> <135556.rc729256913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135556#discussion_r749185499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -347,7 +347,7 @@ let
>        compressorExe = initialRamdisk.compressorExecutableFunction pkgs;
>      in pkgs.writeScriptBin "append-initrd-secrets"
>        ''
> -        #!${pkgs.bash}/bin/bash -e

I see it the same. Closing.
