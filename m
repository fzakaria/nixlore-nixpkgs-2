From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add support for environment file(s)
Date: Wed, 14 Apr 2021 12:08:11 +0000
Message-ID: <119379.rc613188529@nixpkgs.nixlore.dev>
In-Reply-To: <119379.rc613177846@nixpkgs.nixlore.dev>
References: <119379@nixpkgs.nixlore.dev> <119379.rc613177846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119379#discussion_r613188529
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

I can do that (and also thought about it before), anyone else who suggests this?
