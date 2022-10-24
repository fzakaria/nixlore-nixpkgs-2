From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: Use attrs instead of plain text config
Date: Mon, 24 Oct 2022 00:03:30 +0000
Message-ID: <196837.rc1002796122@nixpkgs.nixlore.dev>
In-Reply-To: <196837.patch.2c0042956018@nixpkgs.nixlore.dev>
References: <196837@nixpkgs.nixlore.dev> <196837.patch.2c0042956018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196837#discussion_r1002796122
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -63,6 +73,25 @@ in
>          '';
>        };
>  
> +      config = mkOption {

`settings` is the more used name for this
