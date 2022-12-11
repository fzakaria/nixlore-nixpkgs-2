From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: init at 2.0.0
Date: Sun, 11 Dec 2022 18:01:20 +0000
Message-ID: <204807.rc1045273854@nixpkgs.nixlore.dev>
In-Reply-To: <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
References: <204807@nixpkgs.nixlore.dev> <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204807#discussion_r1045273854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -0,0 +1,39 @@
> [...]
> +{
> +  options = {
> +    services.v2raya = {
> +      enable = options.mkEnableOption (mdDoc "the v2rayA service");
> +    };
> +  };
> +
> +  config = mkIf config.services.v2raya.enable {

I doubt that this service has no options
