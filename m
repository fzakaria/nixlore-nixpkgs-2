From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Small option type adjustments
Date: Tue, 25 May 2021 17:39:00 +0000
Message-ID: <124404.rc639024097@nixpkgs.nixlore.dev>
In-Reply-To: <124404.rc639022134@nixpkgs.nixlore.dev>
References: <124404@nixpkgs.nixlore.dev> <124404.rc639022134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124404#discussion_r639024097
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -119,7 +119,7 @@ in
>        };
>  
>        dataDir = mkOption {
> -        type        = types.str;
> +        type        = types.path;

oh sorry, then I misunderstood the type. I thought this meant that the value needs to start with a "/". I will change it.
