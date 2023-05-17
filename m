From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 14:07:15 +0000
Message-ID: <226088.rc1196581746@nixpkgs.nixlore.dev>
In-Reply-To: <226088.patch.32866f8d5897@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.patch.32866f8d5897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1196581746
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -99,287 +94,282 @@ in {
> [...]
>                      description = mdDoc ''
> -                      The parameters for versioning. Structure depends on
> -                      [versioning.type](#opt-services.syncthing.folders._name_.versioning.type).
> -                      See <https://docs.syncthing.net/users/versioning.html>.
> +                      Automatically create or share folders that this device advertises at the default path.
> +                      See <https://docs.syncthing.net/users/config.html?highlight=autoaccept#config-file-format>.
>                      '';
>                    };

First error @azahi reports is due to these options being removed without a corresponding `freeformType` added.
