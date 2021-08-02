From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add pantheon team
Date: Mon, 02 Aug 2021 12:12:13 +0000
Message-ID: <121829.rc680918343@nixpkgs.nixlore.dev>
In-Reply-To: <121829.rc680620111@nixpkgs.nixlore.dev>
References: <121829@nixpkgs.nixlore.dev> <121829.rc680620111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121829#discussion_r680918343
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -266,5 +266,8 @@ in
>        } // mapAttrs' appConfigToINICompatible cfg.appConfig);
>    };
>  
> -  meta.maintainers = with lib.maintainers; [ ];
> +  meta = with lib; {
> +    maintainers = with maintainers; [ ] ++ teams.pantheon.members;

[Just found this](https://github.com/NixOS/nixpkgs/pull/121780/files#r626486577), maybe will be just fine for us to pick this if both jtojnar and 7c6f434c didn't.
