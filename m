From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Fri, 31 Jul 2020 11:51:01 +0000
Message-ID: <94291.rc463565459@nixpkgs.nixlore.dev>
In-Reply-To: <94291.rc463561088@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.rc463561088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r463565459
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -200,6 +206,18 @@ in
>          description = "HTTP listen port.";
>        };
>  
> +      enableSocket = mkOption {

Thanks, renamed.
