From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options for swap discarding (TRIM)
Date: Sun, 10 Jan 2021 21:49:22 +0000
Message-ID: <108948.rc554627830@nixpkgs.nixlore.dev>
In-Reply-To: <108948.patch.403c61fc9dad@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev> <108948.patch.403c61fc9dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948#discussion_r554627830
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
> @@ -46,6 +46,12 @@ let
>            so the keyfile path should usually start with "/mnt-root/".
>          '';
>        };
> +
> +      allowDiscards = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = "cryptsetup argument --allow-discard on open";

this explains how it works but not what it does.
