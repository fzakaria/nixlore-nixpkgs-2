From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: Add `openFirewall` option
Date: Sun, 17 Oct 2021 12:52:48 +0000
Message-ID: <141861.rc730410875@nixpkgs.nixlore.dev>
In-Reply-To: <141861.patch.43d2eefea6a4@nixpkgs.nixlore.dev>
References: <141861@nixpkgs.nixlore.dev> <141861.patch.43d2eefea6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141861#discussion_r730410875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -94,6 +94,14 @@ in
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

openFirewall should default to `false`. It's not great, but that's what the consensus is.
