From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 13:36:25 +0000
Message-ID: <114024.rc581039328@nixpkgs.nixlore.dev>
In-Reply-To: <114024.patch.f9d9740e68e5@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev> <114024.patch.f9d9740e68e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#discussion_r581039328
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -18,7 +25,7 @@ in {
>  
>      hardware.steam-hardware.enable = true;
>  
> -    environment.systemPackages = [ pkgs.steam ];
> +    environment.systemPackages = [ steam steam.run ];

Why is this needed?
