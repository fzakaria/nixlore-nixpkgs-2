From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: add build machine protocol option
Date: Mon, 01 Aug 2022 06:10:35 +0000
Message-ID: <183076.rc934167959@nixpkgs.nixlore.dev>
In-Reply-To: <183076.rc933776410@nixpkgs.nixlore.dev>
References: <183076@nixpkgs.nixlore.dev> <183076.rc933776410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183076#discussion_r934167959
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -228,6 +228,16 @@ in
>                  The hostname of the build machine.
>                '';
>              };
> +            protocol = mkOption {
> +              type = types.nullOr types.str;

Ah, I didn't know about it.
