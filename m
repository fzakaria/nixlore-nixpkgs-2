From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: add contents module option
Date: Sun, 08 Oct 2023 17:34:50 +0000
Message-ID: <244364.rc1349750891@nixpkgs.nixlore.dev>
In-Reply-To: <244364.rc1321185516@nixpkgs.nixlore.dev>
References: <244364@nixpkgs.nixlore.dev> <244364.rc1321185516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244364#discussion_r1349750891
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -16,6 +16,13 @@ in
>          Size of disk image. Unit is MB.
>        '';
>      };
> +    virtualisation.azureImage.contents = mkOption {
> +      type = with types; listOf attrs;
> +      default = [ ];
> +      description = lib.mdDoc ''
> +        Extra contents to add to the image.

Okay, I already suspected that was a name that's in use everywhere for historic reasons.  I'd certainly be in favor of clarification, but that's for another time.
