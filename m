From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Sat, 05 Nov 2022 17:54:15 +0000
Message-ID: <199077.rc1014671608@nixpkgs.nixlore.dev>
In-Reply-To: <199077.patch.585cf5de84f1@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.patch.585cf5de84f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1014671608
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -212,8 +212,10 @@ in {
>              };
>  
>              path = mkOption {
> -              type = types.str;
> -              default = name;

I think we can keep the default? Removing it makes the example for `services.syncthing.folders` invalid.
