From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Fri, 10 Feb 2023 06:37:06 +0000
Message-ID: <153098.rc1102327956@nixpkgs.nixlore.dev>
In-Reply-To: <153098.rc1102255922@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.rc1102255922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r1102327956
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -21,6 +22,17 @@ in
>  
>        enable = mkEnableOption (lib.mdDoc "udisks2, a DBus service that allows applications to query and manipulate storage devices");
>  
> +      mountAtMedia = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''

It is a victim of copy paste.
