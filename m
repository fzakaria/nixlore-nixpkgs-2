From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: Add `openFirewall` option
Date: Mon, 18 Oct 2021 02:04:45 +0000
Message-ID: <141861.rc730523840@nixpkgs.nixlore.dev>
In-Reply-To: <141861.rc730410875@nixpkgs.nixlore.dev>
References: <141861@nixpkgs.nixlore.dev> <141861.rc730410875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141861#discussion_r730523840
X-GitHub-Login: Enzime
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

@roberth Updated :smile: Is the current description fine or do you have any suggestions for what I should change it to?
