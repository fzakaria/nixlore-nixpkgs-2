From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Include hostname in udhcpc DHCP options
Date: Sun, 07 May 2023 20:15:00 +0000
Message-ID: <229488.rc1186908308@nixpkgs.nixlore.dev>
In-Reply-To: <229488.rc1186727836@nixpkgs.nixlore.dev>
References: <229488@nixpkgs.nixlore.dev> <229488.rc1186727836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229488#discussion_r1186908308
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -39,6 +39,9 @@ let
>        fi
>      '';
>  
> +  udhcpcHostnameArg = if cfg.udhcpc.hostName != ""

I'm just making a bugfix adhering to local conventions (see line below and the script that uses the value further below). Additionally, I'm not a code owner, so I trying to make the smallest possible change.
