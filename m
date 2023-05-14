From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trippy: init
Date: Sun, 14 May 2023 14:04:45 +0000
Message-ID: <231707.rc1193153790@nixpkgs.nixlore.dev>
In-Reply-To: <231707.rc1193112823@nixpkgs.nixlore.dev>
References: <231707@nixpkgs.nixlore.dev> <231707.rc1193112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231707#discussion_r1193153790
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/trippy.nix b/nixos/modules/programs/trippy.nix
> @@ -0,0 +1,24 @@
> [...]
> +{
> +  options = {
> +    programs.trippy = {
> +      enable = lib.mkEnableOption (lib.mdDoc "trippy");
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

We shouldn't need it since there is already a wrapper
