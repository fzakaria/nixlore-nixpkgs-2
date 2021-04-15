From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add support for environment file(s)
Date: Thu, 15 Apr 2021 08:56:20 +0000
Message-ID: <119379.rc613883645@nixpkgs.nixlore.dev>
In-Reply-To: <119379.rc613177846@nixpkgs.nixlore.dev>
References: <119379@nixpkgs.nixlore.dev> <119379.rc613177846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119379#discussion_r613883645
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -59,6 +59,18 @@ let
>          '';
>          };
>  
> +        environmentFile = mkOption {
> +          type = with types; either path (listOf path);

Ok I decided for the `environmentFiles` option as it is less ambiguous in naming and simpler.
