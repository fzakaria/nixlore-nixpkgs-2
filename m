From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Sun, 25 Dec 2022 15:03:59 +0000
Message-ID: <161815.rc1056965355@nixpkgs.nixlore.dev>
In-Reply-To: <161815.rc1055664785@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.rc1055664785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1056965355
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -3,57 +3,62 @@
>  with lib;
>  
>  let
> +  settingsFormat = let
> +    listSep = ",";
> +    allowedTypes = with types; [ bool int float str attrs ];

fixed
