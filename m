From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netboot: add squashfsCompression option
Date: Mon, 08 May 2023 14:13:00 +0000
Message-ID: <230680.rc1187499066@nixpkgs.nixlore.dev>
In-Reply-To: <230680.patch.e5e49df7fd02@nixpkgs.nixlore.dev>
References: <230680@nixpkgs.nixlore.dev> <230680.patch.e5e49df7fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230680#discussion_r1187499066
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -8,6 +8,19 @@ with lib;
>  {
>    options = {
>  
> +    netboot.squashfsCompression = mkOption {
> +      default = with pkgs.stdenv.hostPlatform; "xz -Xdict-size 100% "

Missing type?
