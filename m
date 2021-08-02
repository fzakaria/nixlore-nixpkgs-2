From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add pantheon team
Date: Mon, 02 Aug 2021 02:46:55 +0000
Message-ID: <121829.rc680620111@nixpkgs.nixlore.dev>
In-Reply-To: <121829.patch.8f02a4486d78@nixpkgs.nixlore.dev>
References: <121829@nixpkgs.nixlore.dev> <121829.patch.8f02a4486d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121829#discussion_r680620111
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

Probably will be best if this can be maintained by the freedesktop team, but I am glad to maintain this.
