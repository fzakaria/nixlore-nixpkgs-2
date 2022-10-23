From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: Allow squashfs compression to be customizable
Date: Sun, 23 Oct 2022 19:05:10 +0000
Message-ID: <197132.rc1002754578@nixpkgs.nixlore.dev>
In-Reply-To: <197132.patch.82adbac9e37c@nixpkgs.nixlore.dev>
References: <197132@nixpkgs.nixlore.dev> <197132.patch.82adbac9e37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197132#discussion_r1002754578
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -8,14 +8,22 @@ with lib;
>  {
>    options = {
>  
> -    netboot.storeContents = mkOption {
> +    netboot.store.contents = mkOption {

When you rename options, please use `mkRenamedOptionModule`.
