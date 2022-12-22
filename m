From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networking.defaultGateway: add new option for preferred source address
Date: Thu, 22 Dec 2022 17:07:55 +0000
Message-ID: <168796.rc1055671261@nixpkgs.nixlore.dev>
In-Reply-To: <168796.patch.41cf3ee2ba83@nixpkgs.nixlore.dev>
References: <168796@nixpkgs.nixlore.dev> <168796.patch.41cf3ee2ba83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168796#discussion_r1055671261
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -139,6 +139,16 @@ let
>          description = "The default gateway metric/preference.";
>        };
>  
> +      srcAddress= mkOption {

formatting issue
