From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Tue, 06 Dec 2022 17:32:06 +0000
Message-ID: <144455.rc1041264579@nixpkgs.nixlore.dev>
In-Reply-To: <144455.rc1013442176@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.rc1013442176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r1041264579
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -0,0 +1,28 @@
> [...]
> +  options.services.twingate = {
> +    enable = mkEnableOption (lib.mdDoc "Twingate Client daemon");
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    networking.firewall.checkReversePath = lib.mkDefault false;
> +    networking.networkmanager.enable = true;

This PR has been running for some time now. I'm going to go ahead and merge it and let @antonshkurenko deal with this later.
