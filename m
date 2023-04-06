From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: fix links to config reference
Date: Thu, 06 Apr 2023 10:47:10 +0000
Message-ID: <224971.rc1159634241@nixpkgs.nixlore.dev>
In-Reply-To: <224971.rc1159564735@nixpkgs.nixlore.dev>
References: <224971@nixpkgs.nixlore.dev> <224971.rc1159564735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224971#discussion_r1159634241
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -51,11 +51,11 @@ in
> [...]
>              apply = v: toString v;
> -            description = lib.mdDoc "Garage replication mode, defaults to none, see: <https://garagehq.deuxfleurs.fr/reference_manual/configuration.html#replication_mode> for reference.";
> +            description = lib.mdDoc "Garage replication mode, defaults to none, see: <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#replication-mode> for reference.";
>            };
>          };
>        };
> -      description = lib.mdDoc "Garage configuration, see <https://garagehq.deuxfleurs.fr/reference_manual/configuration.html> for reference.";
> +      description = lib.mdDoc "Garage configuration, see <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/> for reference.";

Ah, blame my browser's poor font rendering.
![screenshot-2023-04-06-18-46-23](https://user-images.githubusercontent.com/15247171/230355177-de4828dc-d87a-49dc-84a0-fa8395daf070.png)
