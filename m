From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make openFirewall options to false for NixOS services
Date: Mon, 05 Dec 2022 10:22:41 +0000
Message-ID: <204618.rc1039409623@nixpkgs.nixlore.dev>
In-Reply-To: <204618.patch.535c434fa831@nixpkgs.nixlore.dev>
References: <204618@nixpkgs.nixlore.dev> <204618.patch.535c434fa831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204618#discussion_r1039409623
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -101,9 +101,7 @@ in {
>  
>        openFirewall = mkOption {
>          type = types.bool;
> -        # Make the behavior consistent with other services. Set the default to
> -        # false and remove the accompanying warning after NixOS 22.05 is released.
> -        default = true;
> +        default = false;

I guess the warning below can be removed here as well.
