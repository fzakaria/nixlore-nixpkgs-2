From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undervolt: expose power limits as Nixopts
Date: Wed, 21 Oct 2020 21:40:23 +0000
Message-ID: <95011.rc509722617@nixpkgs.nixlore.dev>
In-Reply-To: <95011.rc509632117@nixpkgs.nixlore.dev>
References: <95011@nixpkgs.nixlore.dev> <95011.rc509632117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95011#discussion_r509722617
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -21,6 +26,9 @@ let
>  
>      temp-bat = cfg.tempBat;
>      temp-ac = cfg.tempAc;
> +
> +    power-limit-long = mkPLimit cfg.p1.limit cfg.p1.window;
> +    power-limit-short = mkPLimit cfg.p2.limit cfg.p2.window;

The names of the short option are p1 & p2 which are also the terms used in hardware forums etc. I don't think I've ever heard 'long' & 'short' for these.
