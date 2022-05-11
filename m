From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.8.1 -> 0.8.4
Date: Wed, 11 May 2022 10:32:26 +0000
Message-ID: <171101.rc870139934@nixpkgs.nixlore.dev>
In-Reply-To: <171101.patch.82f0b5358896@nixpkgs.nixlore.dev>
References: <171101@nixpkgs.nixlore.dev> <171101.patch.82f0b5358896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171101#discussion_r870139934
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dendrite.nix b/nixos/modules/services/misc/dendrite.nix
> @@ -222,6 +222,13 @@ in
>          for available options with which to populate settings.
>        '';
>      };
> +    openRegistration = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Really enable open registration.

Maybe I just lack sufficient context to understand, but what does this option does? Could this description be improved?
