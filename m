From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbox-agent: init at unstable-2023-03-19
Date: Mon, 01 Apr 2024 22:35:24 +0000
Message-ID: <244549.rc1546925305@nixpkgs.nixlore.dev>
In-Reply-To: <244549.patch.99fb39712827@nixpkgs.nixlore.dev>
References: <244549@nixpkgs.nixlore.dev> <244549.patch.99fb39712827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244549#discussion_r1546925305
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/netbox-agent.nix b/nixos/modules/services/misc/netbox-agent.nix
> @@ -0,0 +1,67 @@
> [...]
> +      '';
> +      default = null;
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.netbox-agent = {
> +      description = "";

no desc
