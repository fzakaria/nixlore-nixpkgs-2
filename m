From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Wed, 27 Apr 2022 17:02:41 +0000
Message-ID: <170460.rc860041184@nixpkgs.nixlore.dev>
In-Reply-To: <170460.rc859713241@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev> <170460.rc859713241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#discussion_r860041184
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -16,4 +16,8 @@ with lib;
>    documentation.nixos.enable = mkDefault false;
>  
>    programs.command-not-found.enable = mkDefault false;
> +
> +  security.polkit.enable = mkDefault false;
> +
> +  services.udisks2.enable = mkDefault false;

Gparted is used in the graphical ISO image. The `minimal.nix` profile is not used by them
