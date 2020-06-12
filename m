From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Fri, 12 Jun 2020 10:41:15 +0000
Message-ID: <89662.rc439343469@nixpkgs.nixlore.dev>
In-Reply-To: <89662.rc436359421@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev> <89662.rc436359421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#discussion_r439343469
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -45,6 +47,21 @@ in
>          '';
>        };
>  
> +      settings = mkOption {
> +        type = with types; attrsOf (oneOf [ bool str ]);
> +        default = {};
> +        description = ''
> +          ssmtp configuration. Refer to

Thanks for the info!
