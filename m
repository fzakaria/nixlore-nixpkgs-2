From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/river: init module
Date: Tue, 16 May 2023 07:40:25 +0000
Message-ID: <232011.rc1194745490@nixpkgs.nixlore.dev>
In-Reply-To: <232011.rc1193589521@nixpkgs.nixlore.dev>
References: <232011@nixpkgs.nixlore.dev> <232011.rc1193589521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232011#discussion_r1194745490
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/river.nix b/nixos/modules/programs/river.nix
> @@ -0,0 +1,62 @@
> [...]
> +    };
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
> +
> +    security = {

Done ! Does it seem fine for you like this ?
